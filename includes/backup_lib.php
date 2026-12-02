<?php


date_default_timezone_set('Asia/Manila');
function backupDir(): string { return dirname(__DIR__) . DIRECTORY_SEPARATOR . 'backups'; }
function backupJsonRead(string $name, $default = []) { $f=backupDir().DIRECTORY_SEPARATOR.$name; if(!is_file($f)) return $default; $v=json_decode((string)file_get_contents($f),true); return is_array($v)?$v:$default; }
function backupJsonWrite(string $name, $value): void { $f=backupDir().DIRECTORY_SEPARATOR.$name; $tmp=$f.'.tmp'; file_put_contents($tmp,json_encode($value,JSON_PRETTY_PRINT|JSON_INVALID_UTF8_SUBSTITUTE),LOCK_EX); rename($tmp,$f); }
function backupLog(string $type,string $status,string $filename,string $message=''): void { $logs=backupJsonRead('backup_logs.json',[]); array_unshift($logs,['type'=>$type,'status'=>$status,'filename'=>$filename,'created_at'=>date('Y-m-d H:i:s'),'timezone'=>'Asia/Manila','message'=>$message]); $logs=array_slice($logs,0,250); backupJsonWrite('backup_logs.json',$logs); }

function backupEntryDateTime(array $entry): ?DateTimeImmutable {
    $filename = basename((string)($entry['filename'] ?? ''));
    if ($filename !== '' && $filename === (string)($entry['filename'] ?? '')) {
        $path = backupDir() . DIRECTORY_SEPARATOR . $filename;
        if (is_file($path)) {
            $mtime = @filemtime($path);
            if ($mtime !== false) {
                $date = new DateTimeImmutable('@' . $mtime);
                return $date->setTimezone(new DateTimeZone('Asia/Manila'));
            }
        }
    }
    $value = trim((string)($entry['created_at'] ?? ''));
    if ($value === '') return null;
    try {
        $sourceTimezone = !empty($entry['timezone'])
            ? new DateTimeZone((string)$entry['timezone'])
            : new DateTimeZone('Asia/Manila');
        return (new DateTimeImmutable($value, $sourceTimezone))->setTimezone(new DateTimeZone('Asia/Manila'));
    } catch (Throwable $e) {
        return null;
    }
}
function backupDisplayTime(array $entry): string {
    $date = backupEntryDateTime($entry);
    return $date ? $date->format('Y-m-d H:i:s') : (string)($entry['created_at'] ?? '');
}
function backupEntryTimestamp(array $entry): int {
    $date = backupEntryDateTime($entry);
    return $date ? $date->getTimestamp() : 0;
}
function backupSqlValue($conn,$v): string { return $v===null?'NULL':("'".$conn->real_escape_string((string)$v)."'"); }
function backupTables($conn): array { $out=[]; $r=$conn->query('SHOW TABLES'); if($r) while($x=$r->fetch_row()) $out[]=$x[0]; sort($out); return $out; }
function backupCreate($conn,string $type,string $actor='Automatic'): array {
    $type=strtolower($type); if(!in_array($type,['full','differential'],true)) throw new RuntimeException('Unknown backup type.');
    $dir=backupDir(); if(!is_dir($dir) && !mkdir($dir,0700,true)) throw new RuntimeException('Cannot create backup directory.');
    $state=backupJsonRead('backup_state.json',[]);
    if($type==='differential' && empty($state['full_created_at'])) throw new RuntimeException('Create a Full Backup before creating a Differential Backup.');
    $tables=backupTables($conn); if(!$tables) throw new RuntimeException('No database tables were found.');
    $filename='stocksentry_'.$type.'_'.date('Ymd_His').'.sql'; $path=$dir.DIRECTORY_SEPARATOR.$filename;
    $fh=fopen($path,'wb'); if(!$fh) throw new RuntimeException('Cannot write to the backups folder.');
    $newState=['full_created_at'=>$state['full_created_at']??null,'tables'=>[]];
    try {
        fwrite($fh,"-- StockSentry {$type} backup\n-- Created: ".date('Y-m-d H:i:s')."\n-- Actor: ".str_replace(["\r","\n"],' ',$actor)."\n-- Differential backups require the latest full backup.\nSET FOREIGN_KEY_CHECKS=0;\n\n");
        foreach($tables as $table){
            $safe=str_replace('`','``',$table); $cr=$conn->query("SHOW CREATE TABLE `{$safe}`"); if(!$cr) throw new RuntimeException('Could not read table structure: '.$table); $create=$cr->fetch_assoc(); $createSql=$create['Create Table']??''; $cr->free();
            $pk=[]; $kr=$conn->query("SHOW KEYS FROM `{$safe}` WHERE Key_name='PRIMARY'"); if($kr) while($k=$kr->fetch_assoc()) $pk[(int)$k['Seq_in_index']]=$k['Column_name']; ksort($pk); $pk=array_values($pk);
            if(!$pk) throw new RuntimeException('Table has no primary key; safe differential backup is not supported for '.$table.'.');
            if($type==='full'){ fwrite($fh,"-- Table: {$table}\nDROP TABLE IF EXISTS `{$safe}`;\n{$createSql};\n"); } else { $ifCreate=preg_replace('/^CREATE TABLE /i','CREATE TABLE IF NOT EXISTS ',$createSql); fwrite($fh,"-- Ensure table exists: {$table}\n{$ifCreate};\n"); }
            $rows=$conn->query("SELECT * FROM `{$safe}`"); if(!$rows) throw new RuntimeException('Could not read table rows: '.$table);
            $current=[]; $columns=[]; $count=0;
            while($row=$rows->fetch_assoc()){
                if(!$columns) $columns=array_keys($row);
                $keyParts=[]; foreach($pk as $col) $keyParts[]=(string)($row[$col]??''); $key=base64_encode(json_encode($keyParts));
                $hash=hash('sha256',json_encode(array_values($row),JSON_INVALID_UTF8_SUBSTITUTE)); $current[$key]=$hash; $count++;
                $oldHash=$state['tables'][$table]['rows'][$key]??null;
                if($type==='full' || $oldHash!==$hash){
                    $cols=array_map(fn($c)=>'`'.str_replace('`','``',$c).'`',array_keys($row)); $vals=array_map(fn($v)=>backupSqlValue($conn,$v),array_values($row));
                    $verb=$type==='full'?'INSERT INTO':'REPLACE INTO'; fwrite($fh,$verb." `{$safe}` (".implode(',',$cols).") VALUES (".implode(',',$vals).");\n");
                }
            }
            $rows->free();
            if($type==='differential'){
                $oldRows=$state['tables'][$table]['rows']??[]; $gone=array_diff_key($oldRows,$current);
                foreach($gone as $encoded=>$unused){ $parts=json_decode(base64_decode($encoded),true); if(!is_array($parts)) continue; $where=[]; foreach($pk as $i=>$col) $where[]='`'.str_replace('`','``',$col).'`='.backupSqlValue($conn,$parts[$i]??null); fwrite($fh,"DELETE FROM `{$safe}` WHERE ".implode(' AND ',$where).";\n"); }
            }
            $newState['tables'][$table]=['created'=>true,'rows'=>$current,'row_count'=>$count];
        }
        fwrite($fh,"\nSET FOREIGN_KEY_CHECKS=1;\n"); fclose($fh);
        if($type==='full') { $newState['full_created_at']=date('Y-m-d H:i:s'); $newState['last_backup_at']=date('Y-m-d H:i:s'); backupJsonWrite('backup_state.json',$newState); }
        

        backupLog($type,'Success',$filename,$actor);
        return ['filename'=>$filename,'path'=>$path,'size'=>filesize($path)];
    } catch(Throwable $e){ if(is_resource($fh)) fclose($fh); @unlink($path); backupLog($type,'Failed',$filename,$e->getMessage()); throw $e; }
}
