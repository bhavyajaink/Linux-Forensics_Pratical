LINUX FORENSICS - SAMPLE EVIDENCE PACK (all data is fake and safe)
==================================================================
Folder layout
 1. carving_files/   6 sample files used to build the USB image (Practicals 2 and 3)
 2. evidence_tree/   fake Linux file tree: /etc, /var/log, /home, /tmp (Practicals 5 and 6)
 3. images/usb.img       ext4 image, files already DELETED  -> Practical 2
 4. images/suspect.img   ext4 image of the fake Linux system -> Practicals 5, 6
 5. build_lab.sh     rebuilds both images (no root needed)

PRACTICAL 2 - Carving (Foremost / Scalpel)
  1. Evidence : images/usb.img   (3 JPG, 1 PNG, 1 PDF, 1 DOCX deleted)
  2. Run      : foremost -v -t jpg,png,pdf,doc -i images/usb.img -o out_foremost
  3. Check    : sha256sum out_foremost/*/* and compare with images/original_file_hashes.txt
  4. Expected : 3 JPG, 1 PNG, 1 PDF (DOCX is a ZIP: use -t zip or doc/docx)
  
  To practise mounting yourself: mkdir carve_lab; copy carving_files, make your own image.

PRACTICAL 3 - ExifTool (use carving_files/ or recovered files)
  1. photo_original.jpg : Canon EOS 200D, GPS 26.9124 N, 75.7873 E, taken 2026-12-03 10:15
  2. photo_edited.jpg   : same photo, Software = Adobe Photoshop, ModifyDate 2026-12-06 (after the original date) -> evidence of editing
  3. photo_no_gps.jpg   : iPhone 13, no GPS tags (like a social-media photo)
  4. report.pdf         : Author Ravi Kumar, Creator Microsoft Word
  5. notes.docx         : Author Ravi Kumar, last modified by Admin, modified 2026-12-05 02:40
  6. diagram.png        : PNG with no EXIF (compare)
 
  Run: exiftool -a -G1 -s carving_files/*   |   exiftool -gps:all carving_files/photo_original.jpg

PRACTICAL 4 - Memory (DumpIt / Volatility)
  A real memory image cannot be made safely in a file pack. Options:
  1. Your own: run DumpIt in a Windows VM (open Notepad, cmd, a browser first), or LiME/AVML
     in a Linux VM, then analyse it with Volatility 3.
  2. Public practice images (search by name, download from the original publisher):
     - Volatility Foundation "memory samples" (cridex.vmem, Stuxnet, Zeus, etc.)
     - MemLabs (Stuxnet999) memory forensics CTT challenges
     - NIST CFReDS data sets, and Digital Corpora
  Practice questions: list processes, find the odd parent, show network connections, find malfind hits.

PRACTICAL 5 - Log and user activity (mount images/suspect.img read-only)
  sudo mkdir -p /mnt/evi && sudo mount -o ro,loop,noexec,noload images/suspect.img /mnt/evi
  (or read directly without root:  debugfs -R "cat /var/log/auth.log" images/suspect.img) Planted story (UTC-style local log time, 5 Dec 2026):
  1. 02:14  brute force on ssh from 203.0.113.9 (5 failed logins)
  2. 02:20  successful login as admin from the same IP
  3. 02:22  new UID 0 backdoor account "sysupd" created (hidden home /home/.sysupd)
  4. 02:25  wget update.sh into hidden folder /tmp/.hidden; chmod +x
  5. 02:26  apt installs netcat and nmap
  6. 02:30  cron job (every 10 min) runs /tmp/.hidden/update.sh      <- persistence
  7. 02:31  admin edits /etc/crontab
  8. 02:40  SanDisk Cruzer Blade USB (serial 4C530001230505117123) attached, PDFs copied
  9. 02:44  admin logs out; "history -c" used to hide commands
  
  Questions: find all of the above using auth.log, syslog, kern.log, .bash_history, /etc/passwd (extra UID 0), /etc/crontab, /etc/fstab, authorized_keys.

PRACTICAL 6 - Plaso timeline
  log2timeline.py --storage-file case.plaso images/suspect.img
  (or on the folder:  log2timeline.py --storage-file logs.plaso evidence_tree/var/log)
  psort.py -o dynamic -w timeline.csv case.plaso "date > '2026-12-05 00:00:00'"
  Correlate the events in the Practical 5 story above. Time zone: Asia/Kolkata (/etc/timezone).
  Note: syslog-style log lines have no year; Plaso asks for/assumes it, so check the year (2026).

Hashes: see images/*.sha256
