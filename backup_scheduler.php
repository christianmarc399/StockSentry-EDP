<?php

if(PHP_SAPI!=='cli'){http_response_code(403);exit("CLI only\n");}
require_once __DIR__.'/includes/db.php'; require_once __DIR__.'/includes/backup_lib.php';
$config=backupJsonRead('backup_schedule.json',['full_enabled'=>true,'full_every_days'=>7,'differential_enabled'=>true]);
$logs=backupJsonRead('backup_logs.json',[]); $now=time(); $lastFull=0; $lastDiff=0;
foreach($logs as $l){if(($l['status']??'')!=='Success')continue; $t=backupEntryTimestamp($l); if(($l['type']??'')==='full' && !$lastFull)$lastFull=$t; if(($l['type']??'')==='differential' && !$lastDiff)$lastDiff=$t;}
try{
  if(!empty($config['full_enabled'])){ $days=max(1,min(365,(int)($config['full_every_days']??7))); if(!$lastFull || $now-$lastFull >= $days*86400){$r=backupCreate($conn,'full','Task Scheduler');echo "FULL: {$r['filename']}\n"; $lastFull=$now;} }
  if(!empty($config['differential_enabled']) && $lastFull && (!$lastDiff || $now-$lastDiff>=86400)){ $r=backupCreate($conn,'differential','Task Scheduler');echo "DIFFERENTIAL: {$r['filename']}\n"; }
}catch(Throwable $e){fwrite(STDERR,'Backup error: '.$e->getMessage()."\n");exit(1);} $conn->close();
