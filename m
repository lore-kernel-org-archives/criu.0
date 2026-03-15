Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.2 with cipher ECDHE-RSA-AES128-GCM-SHA256 (128/128 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 498DA224AF7
	for <criu@lists.linux.dev>; Sun, 15 Mar 2026 06:47:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.client-ip=209.85.221.53
ARC-Seal:i=1; a=rsa-sha256; d=subspace.kernel.org; s=arc-20240116;
	t=1773557272; cv=none; b=LZJIN7g+xz8Ly8U3aq+U4AvY65mJsh8hH18WqsFsZ8l9BWdexNa3l8eJK9MnTKxdg9l31VKGRXG16n75bWidYqMzxVXd7NGoLjbqdB5krteAGyCF6qYeH6S44AnUV/InSoDAXCBbSpMJ3coQ2whEVchONVbe01vtzbaTGE+aFlM=
ARC-Message-Signature:i=1; a=rsa-sha256; d=subspace.kernel.org;
	s=arc-20240116; t=1773557272; c=relaxed/simple;
	bh=KxZHSHntzaRp96A9L86MaJQhCfeucE4ZKzOOjAKXTgE=;
	h=Content-Type:Message-ID:Date:MIME-Version:To:From:Subject:Cc; b=atP5Wd4zHZsv+tTVkO98CAQmhrbF0TWwENO8mP3037oHrdKjTVIgB7ZW8bU1GogUwdE3lyAgXS1n/vSrevAqpGxnvko6bP7Kg7/pOPQn73HaETNEq+5Q9OclH2jJggTX5K/cDy0etKsTYIqtfP4M/nTLM/TjiNhf2wF1yo+k5Wo=
ARC-Authentication-Results:i=1; smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com; spf=pass smtp.mailfrom=gmail.com; dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.b=MKj1LSpL; arc=none smtp.client-ip=209.85.221.53
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.b="MKj1LSpL"
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-439b9b190easo2458062f8f.2
        for <criu@lists.linux.dev>; Sat, 14 Mar 2026 23:47:49 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20230601; t=1773557268; x=1774162068; darn=lists.linux.dev;
        h=cc:subject:from:to:content-language:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to;
        bh=6CgfZ0U9mdUPqOuBx+j0dGfSo3bwrKwSmO8WWRvQkB4=;
        b=MKj1LSpL79RQVXcmEJ2UAULcewacwQGn/B7IQaGaTlLfabT/ZQ6IhDpntXFte2o1ZP
         IDSwpEYXoNXaHh4JYmvV8sy3UEZHkjlcx/sbmBMUEfcMjoW3DLJvIEx1QQGy5emUJH9Z
         VJ4tkiBS4V3CHX2T3u66FbqlGXIKCAoD+Cn4BDy9Bzs6saJGwmiYAuPCi/MbzzLDMIsx
         Z0e4COGZQwC2iUZP2tz+et6hXFl19FQ4ykz7LSoo8LsWh7Hwwo6o59EDQjr24NgH98ij
         WBkrmktCqyPmK9v0AgvDqeFQnO5Vj1ZFizLSquDHlo+9d+afQ26SaIGnxY0LEstGW72A
         n9SA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20251104; t=1773557268; x=1774162068;
        h=cc:subject:from:to:content-language:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to;
        bh=6CgfZ0U9mdUPqOuBx+j0dGfSo3bwrKwSmO8WWRvQkB4=;
        b=Z25wZBkbCshZ7GeEmwDGyaMAQ2KI9Tdb/C4FhyAYfI+OJcl9zYblLTmw9XUqlzgtt2
         ZmpvYZBrJ3K7E/W5WXDoDcGLyRxphqXqTC4cNePpzOJofLhPZ5KCFYZQIukCa7MkBjVC
         roqTtLhFH90y6M/152topeQ9EFJcEvDU4phuBytk3MVVs78optCl1PI+HyFj2ct11yjJ
         /gzCh23NXL/AxEyvU7/dH35VentHi9SYicG/Vd6PVdxau49pSLPcRZrnjTnAXj/66Lm2
         zLfOcUIaxJpRycrCoxnkGvN9JDe8wWXwiXUf3pcsPlgrXkszh9XOs4yux3xYL5i0iHkf
         snTA==
X-Gm-Message-State: AOJu0Yx4ApazY2qtNNbjOVWABZz3ngKnPOR33cTwpLv/SRirESeBdNZH
	E5BlOQ2VtLcaKVKIFHl8n5GrcoMxVckXjW788vzNVYgKB49p4MR+DU2x
X-Gm-Gg: ATEYQzyEQBT4x3DD/3ls8yr5p+AgxpIYyqON2Tjd9xnVxiwUzEYoRKn7SH3RjKkn59y
	adgoWpl/QmOygJpCtX6dyB4NM1oQsuAG7s6XD/6T4QZ1vYF6kNfXLgBGxHoe4tP1iKg85cDIil6
	iPJ3Jxrk2+zB8F8zCetLuDeh1ulQnZRZkYPvK3cVpCiL5gp1ypbcFnWF9TDXuowkZyPlXOndrU0
	6YTmzBZQa3vLRrTZaDmyEj/rntxeWDMPVdLrlulH6+ieE+25DzMY+VaGu+06IJNrLrX9EF6HNPP
	hd2JAi50+0VuVShjgNeD/e5Akyn3i1/knykj/hlFQU0WO8vj5XiMMdKsAWZNf7bzHOJz1iLk525
	hHJKhVWEN2aHoc0UM7zPZls3v5MEQMdrSXrdYM6VKHfAhL9Eo33DB9qDyR5K5MLpTMYC/rdlfxi
	37zyuY6pvMoZQSEMH9hAemB3qk0arK1cXaq11fcAPJpjdizUZjWxsvmbSxZIojG6EgZAtwFQE12
	A==
X-Received: by 2002:a5d:5e01:0:b0:439:c018:60f2 with SMTP id ffacd0b85a97d-43a04d70a6amr16061046f8f.12.1773557268046;
        Sat, 14 Mar 2026 23:47:48 -0700 (PDT)
Received: from [192.168.1.199] ([197.211.63.154])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-439fe19acbbsm33340904f8f.2.2026.03.14.23.47.45
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 14 Mar 2026 23:47:47 -0700 (PDT)
Content-Type: multipart/mixed; boundary="------------N9whai1bBWnYyRbbS0PKwbaC"
Message-ID: <dd18adc9-4ce5-4def-8b6b-76aa11d9817f@gmail.com>
Date: Sun, 15 Mar 2026 07:47:43 +0100
Precedence: bulk
X-Mailing-List: criu@lists.linux.dev
List-Id: <criu.lists.linux.dev>
List-Subscribe: <mailto:criu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:criu+unsubscribe@lists.linux.dev>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Content-Language: en-US
To: Pavel Tikhomirov <ptikhomirov@virtuozzo.com>,
 Radostin Stoyanov <rstoyanov@fedoraproject.org>
From: Ojo Boluwatife Fiyinfoluwa <boluwatifehonour@gmail.com>
Subject: GSoC 2026 Draft Proposal (Checkpointing of POSIX Message Queues)
Cc: criu@lists.linux.dev

This is a multi-part message in MIME format.
--------------N9whai1bBWnYyRbbS0PKwbaC
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

Hello Radostin and Pavel,

	I hope you are doing well. Following our earlier exchange, I have 
completed my draft proposal for the POSIX message queues project and 
would be grateful for your feedback before I submit it on the GSoC 
portal tomorrow.

Since we last spoke, I have:
- Studied August Fu's implementation in full and identified the gap: 
intrusive_mq_peek_all() is a temporary read-resend hack with no kernel 
interface behind it
- Traced the dump failure to criu/files-reg.c:1710
- Read commit 8ce9e947051e (SO_PEEK_OFF) as the reference pattern for 
the kernel interface
- Had PR #2963 merged (CodeQL actions v3 → v4 upgrade)

My proposal covers my full technical approach (a new ioctl in 
ipc/mqueue.c, CRIU dump/restore integration building on Fu's 
scaffolding, and extended ZDTM tests for priority ordering and edge cases.)

I have attached the proposal as a plain text document. Any feedback on 
the technical approach or timeline would be very welcome.

Thank you for your time.

Ojo Boluwatife Fiyinfoluwa
GitHub: https://github.com/fiyinfoluwa001
Gitter: @fiyinfoluwa:gitter.im






﻿PROJECT TITLE: Checkpointing of POSIX message queues




MENTORS: Radostin Stoyanov <rstoyanov@fedoraproject.org>
      Pavel Tikhomirov <ptikhomirov@virtuozzo.com>




PERSONAL INFORMATION:


Name: Ojo Boluwatife Fiyinfoluwa
Email: boluwatifehonour@gmail.com
Github: https://github.com/fiyinfoluwa001
Gitter: @fiyinfoluwa:gitter.im
Location: Lagos, Nigeria
Timezone: GMT + 1












PROBLEM STATEMENT


The problem
The main issue is how the system handles messages. In the present linux 
code, specifically a file called mqueue.c there is currently only one 
way to read a message: pick it up and then take it out.
Just like a physical email box where the moment you view a letter, it 
just disappears or vaporizes, this phenomenon is what is called a 
destructive read. There is no function where you could quickly take a 
look at the message while it’s left safely on the queue.
CRIU (Checkpoint/Restore In Userspace) acts as a button for running 
programs.
It freezes a program => Saves its state to a file => Lets you restart it 
later on.
To achieve the above process, CRIU needs to see what messages would be 
waiting in the inbox, but due to the destructive read or the self 
destruct rule:
CRIU reads the messages to save them → but reading removes them from the 
queue → so the saved state is now broken because the original queue is 
empty.
When CRIU encounters a POSIX message queue file descriptor today, it 
fails at line 1710 in criu/files-reg.c with the error: Can't lookup 
mount for fd path=/mq0.
In other parts of Linux like the Unix domain sockets, there is a command 
called the MSG_PEEK, this command lets you peek at a message without 
removing it. POSIX message queues don’t have that command. Yet.




Why CRIU currently fails
When trying to use CRIU to save a program that uses this message queues, 
it gets confused.
The path problem : CRIU looks for the  queue (like /mq0) and can’t find 
where it lives on the system, it hits a dead end in its code and simply 
gives up.
The safety problem: Even if it found the queue it would not know how to 
peek at the messages without deleting them.
A prior contributor (August Fu) tried solving this problem by building a 
temporary framework (scaffolding). Fu created the fd detection logic, a 
new criu/mqueue.c, a protobuf schema in images/mqueue.proto, and a ZDTM 
test — everything except the kernel interface itself.

To save messages, this contributor had to do something risky:
* Read the message (which then deletes it from the queue)
* Save the data to a file
* Re-send the message back into the queue immediately
As the contributor himself noted in the code that the ‘read-re-send ’ 
hack was temporary, this is dangerous because:
* It changes the timing of the message
* If the system crashes halfway through the process, the message is lost 
forever
The only real way to fix this issue is to go into the linux kernel 
itself and then add a peek feature ( a way for CRIU to look at the 
messages through a window without touching them).

https://raw.githubusercontent.com/fiyinfoluwa001/criu/criu-dev/diagrams/criu-img-proposal.png







The solution: Using sockets as a map


This problem was solved by CRIU for UNIX sockets. Sockets originally had 
the same ‘read => delete’ issue, but this issue was resolved by adding a 
feature called SO_PEEK_OFF
This acts like a digital bookmarker:
* It lets CRIU read data from a socket without consuming it, this 
preserves the original state. This same principle (read without 
destroying), is what POSIX message queues need.

https://raw.githubusercontent.com/fiyinfoluwa001/criu/criu-dev/diagrams/criu-img-solution.png


TECHNICAL APPROACH


The Kernel Patch
We would be focusing on a file called ipc/mqueue.c.
My first approach would be to add a new command (an ioctl) that would 
help us look at the messages without taking anything out. This is how it 
would function:
* Find the inbox (It would take the file descriptor of the message queue 
as input).
* Walkthrough(Inside the kernel, messages are stored in an rb-tree, this 
new command would walk through this tree, starting with the most 
important messages).
* As it is moving through this tree, it copies the content and the 
priority level of every message into a safe buffer for the user, and 
then it tells the user exactly how many messages it found and copied.
* The most important action here is that the command leaves the original 
tree exactly as it found it, nothing is deleted or removed.


By adding this feature, we provide a safer way to back up the queue 
without destroying data.The data structure that holds each message would 
look like this


struct mq_peek_msg {
    unsigned int  priority;
    size_t        msg_len;
    char          msg_ptr[MQ_MSGSIZE_MAX];
};
	

The CRIU Userspace (Dump)
The Detection
When CRIU starts the process of saving a program, it checks or looks at 
every open file, for this I would be adding a check specifically the 
dump_one_file() in criu/files.c to recognize the  POSIX_MQUEUE_MAGIC ID. 
This process tells CRIU that it is not a normal file but a message queue.
The Retrieval
Once CRIU is informed that it’s not a normal file but a queue, it will 
call a new function. Instead of using the old way of deleting and 
re-sending messages, it would use the new kernel command (ioctl) to 
safely copy all messages at once without touching the original queue.
Saving to Image
All the data is taken and then packaged:
* The body and priority of every message are saved using the 
mqueue.proto schema, the one Fu defined that captures both the message 
body and the priority integer..
* The queue’s rules (maxmsg, msgsize, curmsgs)are also recorded using 
mq_getattr()
Cleaning Up Code
The helpful part of August Fu’s work would be kept and the band-aid fix 
would be cut out. I’ll be replacing the temporary read-resend function 
with the clean kernel call.






The CRIU Userspace (Restore)
Rebuilding the inbox
It starts by creating a brand new message queue using the settings saved 
earlier, using  mq_open() with O_CREAT and the saved maxmsg and msgsize 
attributes  to ensure the new inbox has the same limits, like the 
maximum number of messages and the allowed message size as the original one.


Replaying the messages
CRIU goes through the saved list of messages one after the other, 
looking at each message’s body and its priority level. It would then 
send them into the new queue mq_send,  because each message's priority 
integer was saved individually, the kernel's priority queue 
automatically places them back in the correct order, no manual sorting 
necessary.


Fixing the ID
Every open file or queue in a program has  a specific file descriptor. 
To ensure the restored program does not get confused, using dup2 , 
following the same pattern used in criu/pidfd.c to give the new queue 
the exact same ID  number the old one had.


Keeping it clean
All this would be built off of the ground work of the previous developer 
for this part, since the save method is now non-destructive, the restore 
is much more reliable.


Tests
Improving Existing Tests (test/zdtm/static/pmsgque.c)
* Priority Order: I’ll send messages with different importance levels to 
make sure they come out in the right order after a restore.
* Full Queues: I’ll test a scenario where the inbox is completely full 
to ensure that no data is dropped.
* Empty queue: verify CRIU handles a queue with zero messages 
gracefully, no crash, clean restore.
* Multiple Connections: I’ll test scenarios where even if a program has 
several different handles open on the same queue.
Kernel Safety Tests (kselftest, tools/testing/selftests/ipc/)
* Ensure the new ‘peek’ command (ioctl) returns the exact right data
* The command is truly non-destructive and doesn’t change a single bit 
of the original queue


TIMELINE
Community Bonding (May 1 - June 1)
* Research kernel’s internal message systems with mentors guidance
* Confirm the best technical interface with mentors.
* Set up specialized virtual machine for deep-level kernel debugging
* Review open CI and workflow issues on criu-dev branch and contribute 
where possible


Week 1 - 2 (June 2 - 15) : Kernel (Design and scaffolding)
* Create data format and command ID in the kernel header files
* Write initial command handler in ipc/mqueue.c that compiles but 
doesn’t perform actions yet
* Send a short RFC email to mentors documenting design decisions and 
confirming interface approach


Week 3 - 4 (June 16 - 29) : Kernel (Implementation)
* Write the code that scans through the message tree while keeping the 
data safely locked.
* Ensure the system correctly handles empty queues, full queues and very 
large messages.
* Create a simple program to verify that the new command retrieves data 
correctly from the kernel.


Week 5 – 6 (June 30 – July 13) : Kernel (Test and Review)
* Create kselftest suite to prove the new command works correctly
* Update kernel patch based on my mentor’s technical feedback
* Prepare the final code for the official Linux Kernel mailing list


Week 7(July 14 - July 20) : Buffer
* Finish any leftover kernel work or documentation
* Research how CRIU handles other special files to prepare for the 
‘Save’ feature.
* Read criu/pidfd.c and criu/unixsk.c in depth to understand the fd 
handling patterns you'll follow in Week 8-9


Week 8 – 9 (July 21 - August 3) : CRIU (Dump)
* Update CRIU to automatically recognize POSIX message queues during a scan
* Write the code to pull message data from the kernel and save it to the 
file
* Double check that the saved image files contain the correct message 
bodies and priorities
Week 10 - 11 (August 4 - 17) : CRIU (Restore and Test)
* Create the ‘restore’ logic  to rebuild the queue and reload messages 
in their original order.
* Update the pmsgque.c test to check for complex scenarios like priority 
sorting and full queues
* Run the entire suite of CRIU tests to ensure the new features don’t 
break existing ones.


Week 12 (August 18 - 24) : CRIU (Buffer and Polish)
* Update my work based on mentors feedback
* Add instruction for POSIX message queue support to the CRIU wiki page.
* Perform a complete cleanup to ensure all tests pass on the automated 
system


Final Evaluation(August 25)
* Confirm kernel patch is under review on the Linux kernel mailing list
* Open the official PR to add message queue support to CRIU
* Verify that every single test case passes successfully.


Post Contribution
* Address any remaining review feedback on the kernel patch from the 
linux kernel mailing list
* Remain available to help future contributors building on this work
* Continue contributing to  CRIU beyond the scope of this project.


PRIOR CONTRIBUTIONS AND ENGAGEMENT
Codebase Study
* Built CRIU v4.2 from source on Ubuntu 24.04 (kernel 6.8) and then  ran 
a successful checkpoint/restore cycle
* Wrote and ran a C demo program demonstrating the exact problem: 
mq_receive() is destructive, messages are lost on read
* Read August Fu's implementation at github.com/yuntongf/criu (branch: 
posix-mqueue) in full,  identifying the gap: intrusive_mq_peek_all() is 
acknowledged by Fu himself as temporary.
* Traced the dump failure to criu/files-reg.c:1710 and understood why it 
happens
* Read commit 8ce9e947051e (SO_PEEK_OFF socket support) as the reference 
pattern for this project
* Merged PR #2963 , upgraded CodeQL actions from v3 to v4 ahead of 
Node.js 20 end-of-life (April 30, 2026)






CI Investigation (Issue #2911)
* Investigated two failing CI runs (Run #42 and #43) identifying a 
consistent network bridge teardown race condition in the compat-test 
job. Issue was subsequently resolved in PRs #2950 and #2948


ABOUT ME


I am a software developer (backend heavy) in Lagos, Nigeria, with a 
background in C, Linux systems programming, Bash, Javascript and 
Typescript, I am also a penultimate year student at Obafemi Awolowo 
University, Ile-Ife, Osun state,Nigeria, studying Computer Engineering.
  I have been working on Ubuntu 24.04 (kernel 6.8) and have spent the 
past month studying and building genuine familiarity with the CRIU 
codebase, not just reading documentation but also by building the 
project from source, running checkpoint/restore cycles and writing C 
programs to demonstrate the exact problem that my proposal solves.
I chose this project because the problem is specific and the solution 
path is clear. After studying August Fu’s prior implementation, I 
identified that the missing piece is not userspace code but a kernel 
interface that does not exist yet. That gap is what I intend to fill.
I have no competing commitments during the summer and I am available to 
work full time on this project for the full 350 hrs.
--------------N9whai1bBWnYyRbbS0PKwbaC
Content-Type: text/plain; charset=UTF-8; name="GSoC-CRIU-PROPOSAL.txt"
Content-Disposition: attachment; filename="GSoC-CRIU-PROPOSAL.txt"
Content-Transfer-Encoding: base64

77u/UFJPSkVDVCBUSVRMRTogQ2hlY2twb2ludGluZyBvZiBQT1NJWCBtZXNzYWdlIHF1ZXVl
cw0KDQoNCg0KDQpNRU5UT1JTOiBSYWRvc3RpbiBTdG95YW5vdiA8cnN0b3lhbm92QGZlZG9y
YXByb2plY3Qub3JnPg0KICAgICBQYXZlbCBUaWtob21pcm92IDxwdGlraG9taXJvdkB2aXJ0
dW96em8uY29tPg0KDQoNCg0KDQpQRVJTT05BTCBJTkZPUk1BVElPTjoNCg0KDQpOYW1lOiBP
am8gQm9sdXdhdGlmZSBGaXlpbmZvbHV3YQ0KRW1haWw6IGJvbHV3YXRpZmVob25vdXJAZ21h
aWwuY29tDQpHaXRodWI6IGh0dHBzOi8vZ2l0aHViLmNvbS9maXlpbmZvbHV3YTAwMQ0KR2l0
dGVyOiBAZml5aW5mb2x1d2E6Z2l0dGVyLmltDQpMb2NhdGlvbjogTGFnb3MsIE5pZ2VyaWEN
ClRpbWV6b25lOiBHTVQgKyAxDQoNCg0KDQoNCg0KDQoNCg0KDQoNCg0KDQpQUk9CTEVNIFNU
QVRFTUVOVA0KDQoNClRoZSBwcm9ibGVtDQpUaGUgbWFpbiBpc3N1ZSBpcyBob3cgdGhlIHN5
c3RlbSBoYW5kbGVzIG1lc3NhZ2VzLiBJbiB0aGUgcHJlc2VudCBsaW51eCBjb2RlLCBzcGVj
aWZpY2FsbHkgYSBmaWxlIGNhbGxlZCBtcXVldWUuYyB0aGVyZSBpcyBjdXJyZW50bHkgb25s
eSBvbmUgd2F5IHRvIHJlYWQgYSBtZXNzYWdlOiBwaWNrIGl0IHVwIGFuZCB0aGVuIHRha2Ug
aXQgb3V0Lg0KSnVzdCBsaWtlIGEgcGh5c2ljYWwgZW1haWwgYm94IHdoZXJlIHRoZSBtb21l
bnQgeW91IHZpZXcgYSBsZXR0ZXIsIGl0IGp1c3QgZGlzYXBwZWFycyBvciB2YXBvcml6ZXMs
IHRoaXMgcGhlbm9tZW5vbiBpcyB3aGF0IGlzIGNhbGxlZCBhIGRlc3RydWN0aXZlIHJlYWQu
IFRoZXJlIGlzIG5vIGZ1bmN0aW9uIHdoZXJlIHlvdSBjb3VsZCBxdWlja2x5IHRha2UgYSBs
b29rIGF0IHRoZSBtZXNzYWdlIHdoaWxlIGl04oCZcyBsZWZ0IHNhZmVseSBvbiB0aGUgcXVl
dWUuDQpDUklVIChDaGVja3BvaW50L1Jlc3RvcmUgSW4gVXNlcnNwYWNlKSBhY3RzIGFzIGEg
YnV0dG9uIGZvciBydW5uaW5nIHByb2dyYW1zLg0KSXQgZnJlZXplcyBhIHByb2dyYW0gPT4g
U2F2ZXMgaXRzIHN0YXRlIHRvIGEgZmlsZSA9PiBMZXRzIHlvdSByZXN0YXJ0IGl0IGxhdGVy
IG9uLg0KVG8gYWNoaWV2ZSB0aGUgYWJvdmUgcHJvY2VzcywgQ1JJVSBuZWVkcyB0byBzZWUg
d2hhdCBtZXNzYWdlcyB3b3VsZCBiZSB3YWl0aW5nIGluIHRoZSBpbmJveCwgYnV0IGR1ZSB0
byB0aGUgZGVzdHJ1Y3RpdmUgcmVhZCBvciB0aGUgc2VsZiBkZXN0cnVjdCBydWxlOiANCkNS
SVUgcmVhZHMgdGhlIG1lc3NhZ2VzIHRvIHNhdmUgdGhlbSDihpIgYnV0IHJlYWRpbmcgcmVt
b3ZlcyB0aGVtIGZyb20gdGhlIHF1ZXVlIOKGkiBzbyB0aGUgc2F2ZWQgc3RhdGUgaXMgbm93
IGJyb2tlbiBiZWNhdXNlIHRoZSBvcmlnaW5hbCBxdWV1ZSBpcyBlbXB0eS4NCldoZW4gQ1JJ
VSBlbmNvdW50ZXJzIGEgUE9TSVggbWVzc2FnZSBxdWV1ZSBmaWxlIGRlc2NyaXB0b3IgdG9k
YXksIGl0IGZhaWxzIGF0IGxpbmUgMTcxMCBpbiBjcml1L2ZpbGVzLXJlZy5jIHdpdGggdGhl
IGVycm9yOiBDYW4ndCBsb29rdXAgbW91bnQgZm9yIGZkIHBhdGg9L21xMC4NCkluIG90aGVy
IHBhcnRzIG9mIExpbnV4IGxpa2UgdGhlIFVuaXggZG9tYWluIHNvY2tldHMsIHRoZXJlIGlz
IGEgY29tbWFuZCBjYWxsZWQgdGhlIE1TR19QRUVLLCB0aGlzIGNvbW1hbmQgbGV0cyB5b3Ug
cGVlayBhdCBhIG1lc3NhZ2Ugd2l0aG91dCByZW1vdmluZyBpdC4gUE9TSVggbWVzc2FnZSBx
dWV1ZXMgZG9u4oCZdCBoYXZlIHRoYXQgY29tbWFuZC4gWWV0Lg0KDQoNCg0KDQpXaHkgQ1JJ
VSBjdXJyZW50bHkgZmFpbHMNCldoZW4gdHJ5aW5nIHRvIHVzZSBDUklVIHRvIHNhdmUgYSBw
cm9ncmFtIHRoYXQgdXNlcyB0aGlzIG1lc3NhZ2UgcXVldWVzLCBpdCBnZXRzIGNvbmZ1c2Vk
LiANClRoZSBwYXRoIHByb2JsZW0gOiBDUklVIGxvb2tzIGZvciB0aGUgIHF1ZXVlIChsaWtl
IC9tcTApIGFuZCBjYW7igJl0IGZpbmQgd2hlcmUgaXQgbGl2ZXMgb24gdGhlIHN5c3RlbSwg
aXQgaGl0cyBhIGRlYWQgZW5kIGluIGl0cyBjb2RlIGFuZCBzaW1wbHkgZ2l2ZXMgdXAuDQpU
aGUgc2FmZXR5IHByb2JsZW06IEV2ZW4gaWYgaXQgZm91bmQgdGhlIHF1ZXVlIGl0IHdvdWxk
IG5vdCBrbm93IGhvdyB0byBwZWVrIGF0IHRoZSBtZXNzYWdlcyB3aXRob3V0IGRlbGV0aW5n
IHRoZW0uDQpBIHByaW9yIGNvbnRyaWJ1dG9yIChBdWd1c3QgRnUpIHRyaWVkIHNvbHZpbmcg
dGhpcyBwcm9ibGVtIGJ5IGJ1aWxkaW5nIGEgdGVtcG9yYXJ5IGZyYW1ld29yayAoc2NhZmZv
bGRpbmcpLiBGdSBjcmVhdGVkIHRoZSBmZCBkZXRlY3Rpb24gbG9naWMsIGEgbmV3IGNyaXUv
bXF1ZXVlLmMsIGEgcHJvdG9idWYgc2NoZW1hIGluIGltYWdlcy9tcXVldWUucHJvdG8sIGFu
ZCBhIFpEVE0gdGVzdCDigJQgZXZlcnl0aGluZyBleGNlcHQgdGhlIGtlcm5lbCBpbnRlcmZh
Y2UgaXRzZWxmLg0KDQpUbyBzYXZlIG1lc3NhZ2VzLCB0aGlzIGNvbnRyaWJ1dG9yIGhhZCB0
byBkbyBzb21ldGhpbmcgcmlza3k6DQoqIFJlYWQgdGhlIG1lc3NhZ2UgKHdoaWNoIHRoZW4g
ZGVsZXRlcyBpdCBmcm9tIHRoZSBxdWV1ZSkNCiogU2F2ZSB0aGUgZGF0YSB0byBhIGZpbGUN
CiogUmUtc2VuZCB0aGUgbWVzc2FnZSBiYWNrIGludG8gdGhlIHF1ZXVlIGltbWVkaWF0ZWx5
DQpBcyB0aGUgY29udHJpYnV0b3IgaGltc2VsZiBub3RlZCBpbiB0aGUgY29kZSB0aGF0IHRo
ZSDigJhyZWFkLXJlLXNlbmQg4oCZIGhhY2sgd2FzIHRlbXBvcmFyeSwgdGhpcyBpcyBkYW5n
ZXJvdXMgYmVjYXVzZToNCiogSXQgY2hhbmdlcyB0aGUgdGltaW5nIG9mIHRoZSBtZXNzYWdl
DQoqIElmIHRoZSBzeXN0ZW0gY3Jhc2hlcyBoYWxmd2F5IHRocm91Z2ggdGhlIHByb2Nlc3Ms
IHRoZSBtZXNzYWdlIGlzIGxvc3QgZm9yZXZlcg0KVGhlIG9ubHkgcmVhbCB3YXkgdG8gZml4
IHRoaXMgaXNzdWUgaXMgdG8gZ28gaW50byB0aGUgbGludXgga2VybmVsIGl0c2VsZiBhbmQg
dGhlbiBhZGQgYSBwZWVrIGZlYXR1cmUgKCBhIHdheSBmb3IgQ1JJVSB0byBsb29rIGF0IHRo
ZSBtZXNzYWdlcyB0aHJvdWdoIGEgd2luZG93IHdpdGhvdXQgdG91Y2hpbmcgdGhlbSkuDQoN
Cmh0dHBzOi8vcmF3LmdpdGh1YnVzZXJjb250ZW50LmNvbS9maXlpbmZvbHV3YTAwMS9jcml1
L2NyaXUtZGV2L2RpYWdyYW1zL2NyaXUtaW1nLXByb3Bvc2FsLnBuZw0KDQoNCg0KDQoNCg0K
DQpUaGUgc29sdXRpb246IFVzaW5nIHNvY2tldHMgYXMgYSBtYXANCg0KDQpUaGlzIHByb2Js
ZW0gd2FzIHNvbHZlZCBieSBDUklVIGZvciBVTklYIHNvY2tldHMuIFNvY2tldHMgb3JpZ2lu
YWxseSBoYWQgdGhlIHNhbWUg4oCYcmVhZCA9PiBkZWxldGXigJkgaXNzdWUsIGJ1dCB0aGlz
IGlzc3VlIHdhcyByZXNvbHZlZCBieSBhZGRpbmcgYSBmZWF0dXJlIGNhbGxlZCBTT19QRUVL
X09GRg0KVGhpcyBhY3RzIGxpa2UgYSBkaWdpdGFsIGJvb2ttYXJrZXI6DQoqIEl0IGxldHMg
Q1JJVSByZWFkIGRhdGEgZnJvbSBhIHNvY2tldCB3aXRob3V0IGNvbnN1bWluZyBpdCwgdGhp
cyBwcmVzZXJ2ZXMgdGhlIG9yaWdpbmFsIHN0YXRlLiBUaGlzIHNhbWUgcHJpbmNpcGxlIChy
ZWFkIHdpdGhvdXQgZGVzdHJveWluZyksIGlzIHdoYXQgUE9TSVggbWVzc2FnZSBxdWV1ZXMg
bmVlZC4NCiAgDQpodHRwczovL3Jhdy5naXRodWJ1c2VyY29udGVudC5jb20vZml5aW5mb2x1
d2EwMDEvY3JpdS9jcml1LWRldi9kaWFncmFtcy9jcml1LWltZy1zb2x1dGlvbi5wbmcNCg0K
DQpURUNITklDQUwgQVBQUk9BQ0gNCg0KDQpUaGUgS2VybmVsIFBhdGNoDQpXZSB3b3VsZCBi
ZSBmb2N1c2luZyBvbiBhIGZpbGUgY2FsbGVkIGlwYy9tcXVldWUuYy4NCk15IGZpcnN0IGFw
cHJvYWNoIHdvdWxkIGJlIHRvIGFkZCBhIG5ldyBjb21tYW5kIChhbiBpb2N0bCkgdGhhdCB3
b3VsZCBoZWxwIHVzIGxvb2sgYXQgdGhlIG1lc3NhZ2VzIHdpdGhvdXQgdGFraW5nIGFueXRo
aW5nIG91dC4gVGhpcyBpcyBob3cgaXQgd291bGQgZnVuY3Rpb246DQoqIEZpbmQgdGhlIGlu
Ym94IChJdCB3b3VsZCB0YWtlIHRoZSBmaWxlIGRlc2NyaXB0b3Igb2YgdGhlIG1lc3NhZ2Ug
cXVldWUgYXMgaW5wdXQpLg0KKiBXYWxrdGhyb3VnaChJbnNpZGUgdGhlIGtlcm5lbCwgbWVz
c2FnZXMgYXJlIHN0b3JlZCBpbiBhbiByYi10cmVlLCB0aGlzIG5ldyBjb21tYW5kIHdvdWxk
IHdhbGsgdGhyb3VnaCB0aGlzIHRyZWUsIHN0YXJ0aW5nIHdpdGggdGhlIG1vc3QgaW1wb3J0
YW50IG1lc3NhZ2VzKS4gDQoqIEFzIGl0IGlzIG1vdmluZyB0aHJvdWdoIHRoaXMgdHJlZSwg
aXQgY29waWVzIHRoZSBjb250ZW50IGFuZCB0aGUgcHJpb3JpdHkgbGV2ZWwgb2YgZXZlcnkg
bWVzc2FnZSBpbnRvIGEgc2FmZSBidWZmZXIgZm9yIHRoZSB1c2VyLCBhbmQgdGhlbiBpdCB0
ZWxscyB0aGUgdXNlciBleGFjdGx5IGhvdyBtYW55IG1lc3NhZ2VzIGl0IGZvdW5kIGFuZCBj
b3BpZWQuDQoqIFRoZSBtb3N0IGltcG9ydGFudCBhY3Rpb24gaGVyZSBpcyB0aGF0IHRoZSBj
b21tYW5kIGxlYXZlcyB0aGUgb3JpZ2luYWwgdHJlZSBleGFjdGx5IGFzIGl0IGZvdW5kIGl0
LCBub3RoaW5nIGlzIGRlbGV0ZWQgb3IgcmVtb3ZlZC4NCg0KDQpCeSBhZGRpbmcgdGhpcyBm
ZWF0dXJlLCB3ZSBwcm92aWRlIGEgc2FmZXIgd2F5IHRvIGJhY2sgdXAgdGhlIHF1ZXVlIHdp
dGhvdXQgZGVzdHJveWluZyBkYXRhLlRoZSBkYXRhIHN0cnVjdHVyZSB0aGF0IGhvbGRzIGVh
Y2ggbWVzc2FnZSB3b3VsZCBsb29rIGxpa2UgdGhpcw0KDQoNCnN0cnVjdCBtcV9wZWVrX21z
ZyB7DQogICB1bnNpZ25lZCBpbnQgIHByaW9yaXR5Ow0KICAgc2l6ZV90ICAgICAgICBtc2df
bGVuOw0KICAgY2hhciAgICAgICAgICBtc2dfcHRyW01RX01TR1NJWkVfTUFYXTsNCn07DQoJ
DQoNClRoZSBDUklVIFVzZXJzcGFjZSAoRHVtcCkNClRoZSBEZXRlY3Rpb24NCldoZW4gQ1JJ
VSBzdGFydHMgdGhlIHByb2Nlc3Mgb2Ygc2F2aW5nIGEgcHJvZ3JhbSwgaXQgY2hlY2tzIG9y
IGxvb2tzIGF0IGV2ZXJ5IG9wZW4gZmlsZSwgZm9yIHRoaXMgSSB3b3VsZCBiZSBhZGRpbmcg
YSBjaGVjayBzcGVjaWZpY2FsbHkgdGhlIGR1bXBfb25lX2ZpbGUoKSBpbiBjcml1L2ZpbGVz
LmMgdG8gcmVjb2duaXplIHRoZSAgUE9TSVhfTVFVRVVFX01BR0lDIElELiBUaGlzIHByb2Nl
c3MgdGVsbHMgQ1JJVSB0aGF0IGl0IGlzIG5vdCBhIG5vcm1hbCBmaWxlIGJ1dCBhIG1lc3Nh
Z2UgcXVldWUuDQpUaGUgUmV0cmlldmFsDQpPbmNlIENSSVUgaXMgaW5mb3JtZWQgdGhhdCBp
dOKAmXMgbm90IGEgbm9ybWFsIGZpbGUgYnV0IGEgcXVldWUsIGl0IHdpbGwgY2FsbCBhIG5l
dyBmdW5jdGlvbi4gSW5zdGVhZCBvZiB1c2luZyB0aGUgb2xkIHdheSBvZiBkZWxldGluZyBh
bmQgcmUtc2VuZGluZyBtZXNzYWdlcywgaXQgd291bGQgdXNlIHRoZSBuZXcga2VybmVsIGNv
bW1hbmQgKGlvY3RsKSB0byBzYWZlbHkgY29weSBhbGwgbWVzc2FnZXMgYXQgb25jZSB3aXRo
b3V0IHRvdWNoaW5nIHRoZSBvcmlnaW5hbCBxdWV1ZS4NClNhdmluZyB0byBJbWFnZQ0KQWxs
IHRoZSBkYXRhIGlzIHRha2VuIGFuZCB0aGVuIHBhY2thZ2VkOg0KKiBUaGUgYm9keSBhbmQg
cHJpb3JpdHkgb2YgZXZlcnkgbWVzc2FnZSBhcmUgc2F2ZWQgdXNpbmcgdGhlIG1xdWV1ZS5w
cm90byBzY2hlbWEsIHRoZSBvbmUgRnUgZGVmaW5lZCB0aGF0IGNhcHR1cmVzIGJvdGggdGhl
IG1lc3NhZ2UgYm9keSBhbmQgdGhlIHByaW9yaXR5IGludGVnZXIuLg0KKiBUaGUgcXVldWXi
gJlzIHJ1bGVzIChtYXhtc2csIG1zZ3NpemUsIGN1cm1zZ3MpYXJlIGFsc28gcmVjb3JkZWQg
dXNpbmcgbXFfZ2V0YXR0cigpDQpDbGVhbmluZyBVcCBDb2RlDQpUaGUgaGVscGZ1bCBwYXJ0
IG9mIEF1Z3VzdCBGdeKAmXMgd29yayB3b3VsZCBiZSBrZXB0IGFuZCB0aGUgYmFuZC1haWQg
Zml4IHdvdWxkIGJlIGN1dCBvdXQuIEnigJlsbCBiZSByZXBsYWNpbmcgdGhlIHRlbXBvcmFy
eSByZWFkLXJlc2VuZCBmdW5jdGlvbiB3aXRoIHRoZSBjbGVhbiBrZXJuZWwgY2FsbC4NCg0K
DQoNCg0KDQoNClRoZSBDUklVIFVzZXJzcGFjZSAoUmVzdG9yZSkNClJlYnVpbGRpbmcgdGhl
IGluYm94DQpJdCBzdGFydHMgYnkgY3JlYXRpbmcgYSBicmFuZCBuZXcgbWVzc2FnZSBxdWV1
ZSB1c2luZyB0aGUgc2V0dGluZ3Mgc2F2ZWQgZWFybGllciwgdXNpbmcgIG1xX29wZW4oKSB3
aXRoIE9fQ1JFQVQgYW5kIHRoZSBzYXZlZCBtYXhtc2cgYW5kIG1zZ3NpemUgYXR0cmlidXRl
cyAgdG8gZW5zdXJlIHRoZSBuZXcgaW5ib3ggaGFzIHRoZSBzYW1lIGxpbWl0cywgbGlrZSB0
aGUgbWF4aW11bSBudW1iZXIgb2YgbWVzc2FnZXMgYW5kIHRoZSBhbGxvd2VkIG1lc3NhZ2Ug
c2l6ZSBhcyB0aGUgb3JpZ2luYWwgb25lLg0KDQoNClJlcGxheWluZyB0aGUgbWVzc2FnZXMg
DQpDUklVIGdvZXMgdGhyb3VnaCB0aGUgc2F2ZWQgbGlzdCBvZiBtZXNzYWdlcyBvbmUgYWZ0
ZXIgdGhlIG90aGVyLCBsb29raW5nIGF0IGVhY2ggbWVzc2FnZeKAmXMgYm9keSBhbmQgaXRz
IHByaW9yaXR5IGxldmVsLiBJdCB3b3VsZCB0aGVuIHNlbmQgdGhlbSBpbnRvIHRoZSBuZXcg
cXVldWUgbXFfc2VuZCwgIGJlY2F1c2UgZWFjaCBtZXNzYWdlJ3MgcHJpb3JpdHkgaW50ZWdl
ciB3YXMgc2F2ZWQgaW5kaXZpZHVhbGx5LCB0aGUga2VybmVsJ3MgcHJpb3JpdHkgcXVldWUg
YXV0b21hdGljYWxseSBwbGFjZXMgdGhlbSBiYWNrIGluIHRoZSBjb3JyZWN0IG9yZGVyLCBu
byBtYW51YWwgc29ydGluZyBuZWNlc3NhcnkuDQoNCg0KRml4aW5nIHRoZSBJRA0KRXZlcnkg
b3BlbiBmaWxlIG9yIHF1ZXVlIGluIGEgcHJvZ3JhbSBoYXMgIGEgc3BlY2lmaWMgZmlsZSBk
ZXNjcmlwdG9yLiBUbyBlbnN1cmUgdGhlIHJlc3RvcmVkIHByb2dyYW0gZG9lcyBub3QgZ2V0
IGNvbmZ1c2VkLCB1c2luZyBkdXAyICwgZm9sbG93aW5nIHRoZSBzYW1lIHBhdHRlcm4gdXNl
ZCBpbiBjcml1L3BpZGZkLmMgdG8gZ2l2ZSB0aGUgbmV3IHF1ZXVlIHRoZSBleGFjdCBzYW1l
IElEICBudW1iZXIgdGhlIG9sZCBvbmUgaGFkLg0KDQoNCktlZXBpbmcgaXQgY2xlYW4NCkFs
bCB0aGlzIHdvdWxkIGJlIGJ1aWx0IG9mZiBvZiB0aGUgZ3JvdW5kIHdvcmsgb2YgdGhlIHBy
ZXZpb3VzIGRldmVsb3BlciBmb3IgdGhpcyBwYXJ0LCBzaW5jZSB0aGUgc2F2ZSBtZXRob2Qg
aXMgbm93IG5vbi1kZXN0cnVjdGl2ZSwgdGhlIHJlc3RvcmUgaXMgbXVjaCBtb3JlIHJlbGlh
YmxlLg0KDQoNClRlc3RzDQpJbXByb3ZpbmcgRXhpc3RpbmcgVGVzdHMgKHRlc3QvemR0bS9z
dGF0aWMvcG1zZ3F1ZS5jKQ0KKiBQcmlvcml0eSBPcmRlcjogSeKAmWxsIHNlbmQgbWVzc2Fn
ZXMgd2l0aCBkaWZmZXJlbnQgaW1wb3J0YW5jZSBsZXZlbHMgdG8gbWFrZSBzdXJlIHRoZXkg
Y29tZSBvdXQgaW4gdGhlIHJpZ2h0IG9yZGVyIGFmdGVyIGEgcmVzdG9yZS4NCiogRnVsbCBR
dWV1ZXM6IEnigJlsbCB0ZXN0IGEgc2NlbmFyaW8gd2hlcmUgdGhlIGluYm94IGlzIGNvbXBs
ZXRlbHkgZnVsbCB0byBlbnN1cmUgdGhhdCBubyBkYXRhIGlzIGRyb3BwZWQuDQoqIEVtcHR5
IHF1ZXVlOiB2ZXJpZnkgQ1JJVSBoYW5kbGVzIGEgcXVldWUgd2l0aCB6ZXJvIG1lc3NhZ2Vz
IGdyYWNlZnVsbHksIG5vIGNyYXNoLCBjbGVhbiByZXN0b3JlLg0KKiBNdWx0aXBsZSBDb25u
ZWN0aW9uczogSeKAmWxsIHRlc3Qgc2NlbmFyaW9zIHdoZXJlIGV2ZW4gaWYgYSBwcm9ncmFt
IGhhcyBzZXZlcmFsIGRpZmZlcmVudCBoYW5kbGVzIG9wZW4gb24gdGhlIHNhbWUgcXVldWUu
DQpLZXJuZWwgU2FmZXR5IFRlc3RzIChrc2VsZnRlc3QsIHRvb2xzL3Rlc3Rpbmcvc2VsZnRl
c3RzL2lwYy8pDQoqIEVuc3VyZSB0aGUgbmV3IOKAmHBlZWvigJkgY29tbWFuZCAoaW9jdGwp
IHJldHVybnMgdGhlIGV4YWN0IHJpZ2h0IGRhdGENCiogVGhlIGNvbW1hbmQgaXMgdHJ1bHkg
bm9uLWRlc3RydWN0aXZlIGFuZCBkb2VzbuKAmXQgY2hhbmdlIGEgc2luZ2xlIGJpdCBvZiB0
aGUgb3JpZ2luYWwgcXVldWUNCg0KDQpUSU1FTElORQ0KQ29tbXVuaXR5IEJvbmRpbmcgKE1h
eSAxIC0gSnVuZSAxKQ0KKiBSZXNlYXJjaCBrZXJuZWzigJlzIGludGVybmFsIG1lc3NhZ2Ug
c3lzdGVtcyB3aXRoIG1lbnRvcnMgZ3VpZGFuY2UNCiogQ29uZmlybSB0aGUgYmVzdCB0ZWNo
bmljYWwgaW50ZXJmYWNlIHdpdGggbWVudG9ycy4NCiogU2V0IHVwIHNwZWNpYWxpemVkIHZp
cnR1YWwgbWFjaGluZSBmb3IgZGVlcC1sZXZlbCBrZXJuZWwgZGVidWdnaW5nDQoqIFJldmll
dyBvcGVuIENJIGFuZCB3b3JrZmxvdyBpc3N1ZXMgb24gY3JpdS1kZXYgYnJhbmNoIGFuZCBj
b250cmlidXRlIHdoZXJlIHBvc3NpYmxlDQoNCg0KV2VlayAxIC0gMiAoSnVuZSAyIC0gMTUp
IDogS2VybmVsIChEZXNpZ24gYW5kIHNjYWZmb2xkaW5nKQ0KKiBDcmVhdGUgZGF0YSBmb3Jt
YXQgYW5kIGNvbW1hbmQgSUQgaW4gdGhlIGtlcm5lbCBoZWFkZXIgZmlsZXMNCiogV3JpdGUg
aW5pdGlhbCBjb21tYW5kIGhhbmRsZXIgaW4gaXBjL21xdWV1ZS5jIHRoYXQgY29tcGlsZXMg
YnV0IGRvZXNu4oCZdCBwZXJmb3JtIGFjdGlvbnMgeWV0DQoqIFNlbmQgYSBzaG9ydCBSRkMg
ZW1haWwgdG8gbWVudG9ycyBkb2N1bWVudGluZyBkZXNpZ24gZGVjaXNpb25zIGFuZCBjb25m
aXJtaW5nIGludGVyZmFjZSBhcHByb2FjaA0KDQoNCldlZWsgMyAtIDQgKEp1bmUgMTYgLSAy
OSkgOiBLZXJuZWwgKEltcGxlbWVudGF0aW9uKQ0KKiBXcml0ZSB0aGUgY29kZSB0aGF0IHNj
YW5zIHRocm91Z2ggdGhlIG1lc3NhZ2UgdHJlZSB3aGlsZSBrZWVwaW5nIHRoZSBkYXRhIHNh
ZmVseSBsb2NrZWQuDQoqIEVuc3VyZSB0aGUgc3lzdGVtIGNvcnJlY3RseSBoYW5kbGVzIGVt
cHR5IHF1ZXVlcywgZnVsbCBxdWV1ZXMgYW5kIHZlcnkgbGFyZ2UgbWVzc2FnZXMuDQoqIENy
ZWF0ZSBhIHNpbXBsZSBwcm9ncmFtIHRvIHZlcmlmeSB0aGF0IHRoZSBuZXcgY29tbWFuZCBy
ZXRyaWV2ZXMgZGF0YSBjb3JyZWN0bHkgZnJvbSB0aGUga2VybmVsLg0KDQoNCldlZWsgNSDi
gJMgNiAoSnVuZSAzMCDigJMgSnVseSAxMykgOiBLZXJuZWwgKFRlc3QgYW5kIFJldmlldykN
CiogQ3JlYXRlIGtzZWxmdGVzdCBzdWl0ZSB0byBwcm92ZSB0aGUgbmV3IGNvbW1hbmQgd29y
a3MgY29ycmVjdGx5DQoqIFVwZGF0ZSBrZXJuZWwgcGF0Y2ggYmFzZWQgb24gbXkgbWVudG9y
4oCZcyB0ZWNobmljYWwgZmVlZGJhY2sNCiogUHJlcGFyZSB0aGUgZmluYWwgY29kZSBmb3Ig
dGhlIG9mZmljaWFsIExpbnV4IEtlcm5lbCBtYWlsaW5nIGxpc3QNCg0KDQpXZWVrIDcoSnVs
eSAxNCAtIEp1bHkgMjApIDogQnVmZmVyDQoqIEZpbmlzaCBhbnkgbGVmdG92ZXIga2VybmVs
IHdvcmsgb3IgZG9jdW1lbnRhdGlvbg0KKiBSZXNlYXJjaCBob3cgQ1JJVSBoYW5kbGVzIG90
aGVyIHNwZWNpYWwgZmlsZXMgdG8gcHJlcGFyZSBmb3IgdGhlIOKAmFNhdmXigJkgZmVhdHVy
ZS4gDQoqIFJlYWQgY3JpdS9waWRmZC5jIGFuZCBjcml1L3VuaXhzay5jIGluIGRlcHRoIHRv
IHVuZGVyc3RhbmQgdGhlIGZkIGhhbmRsaW5nIHBhdHRlcm5zIHlvdSdsbCBmb2xsb3cgaW4g
V2VlayA4LTkNCg0KDQpXZWVrIDgg4oCTIDkgKEp1bHkgMjEgLSBBdWd1c3QgMykgOiBDUklV
IChEdW1wKQ0KKiBVcGRhdGUgQ1JJVSB0byBhdXRvbWF0aWNhbGx5IHJlY29nbml6ZSBQT1NJ
WCBtZXNzYWdlIHF1ZXVlcyBkdXJpbmcgYSBzY2FuDQoqIFdyaXRlIHRoZSBjb2RlIHRvIHB1
bGwgbWVzc2FnZSBkYXRhIGZyb20gdGhlIGtlcm5lbCBhbmQgc2F2ZSBpdCB0byB0aGUgZmls
ZQ0KKiBEb3VibGUgY2hlY2sgdGhhdCB0aGUgc2F2ZWQgaW1hZ2UgZmlsZXMgY29udGFpbiB0
aGUgY29ycmVjdCBtZXNzYWdlIGJvZGllcyBhbmQgcHJpb3JpdGllcw0KV2VlayAxMCAtIDEx
IChBdWd1c3QgNCAtIDE3KSA6IENSSVUgKFJlc3RvcmUgYW5kIFRlc3QpDQoqIENyZWF0ZSB0
aGUg4oCYcmVzdG9yZeKAmSBsb2dpYyAgdG8gcmVidWlsZCB0aGUgcXVldWUgYW5kIHJlbG9h
ZCBtZXNzYWdlcyBpbiB0aGVpciBvcmlnaW5hbCBvcmRlci4NCiogVXBkYXRlIHRoZSBwbXNn
cXVlLmMgdGVzdCB0byBjaGVjayBmb3IgY29tcGxleCBzY2VuYXJpb3MgbGlrZSBwcmlvcml0
eSBzb3J0aW5nIGFuZCBmdWxsIHF1ZXVlcw0KKiBSdW4gdGhlIGVudGlyZSBzdWl0ZSBvZiBD
UklVIHRlc3RzIHRvIGVuc3VyZSB0aGUgbmV3IGZlYXR1cmVzIGRvbuKAmXQgIGJyZWFrIGV4
aXN0aW5nIG9uZXMuDQoNCg0KV2VlayAxMiAoQXVndXN0IDE4IC0gMjQpIDogQ1JJVSAoQnVm
ZmVyIGFuZCBQb2xpc2gpDQoqIFVwZGF0ZSBteSB3b3JrIGJhc2VkIG9uIG1lbnRvcnMgZmVl
ZGJhY2sNCiogQWRkIGluc3RydWN0aW9uIGZvciBQT1NJWCBtZXNzYWdlIHF1ZXVlIHN1cHBv
cnQgdG8gdGhlIENSSVUgd2lraSBwYWdlLg0KKiBQZXJmb3JtIGEgY29tcGxldGUgY2xlYW51
cCB0byBlbnN1cmUgYWxsIHRlc3RzIHBhc3Mgb24gdGhlIGF1dG9tYXRlZCBzeXN0ZW0NCg0K
DQpGaW5hbCBFdmFsdWF0aW9uKEF1Z3VzdCAyNSkNCiogQ29uZmlybSBrZXJuZWwgcGF0Y2gg
aXMgdW5kZXIgcmV2aWV3IG9uIHRoZSBMaW51eCBrZXJuZWwgbWFpbGluZyBsaXN0DQoqIE9w
ZW4gdGhlIG9mZmljaWFsIFBSIHRvIGFkZCBtZXNzYWdlIHF1ZXVlIHN1cHBvcnQgdG8gQ1JJ
VQ0KKiBWZXJpZnkgdGhhdCBldmVyeSBzaW5nbGUgdGVzdCBjYXNlIHBhc3NlcyBzdWNjZXNz
ZnVsbHkuDQoNCg0KUG9zdCBDb250cmlidXRpb24NCiogQWRkcmVzcyBhbnkgcmVtYWluaW5n
IHJldmlldyBmZWVkYmFjayBvbiB0aGUga2VybmVsIHBhdGNoIGZyb20gdGhlIGxpbnV4IGtl
cm5lbCBtYWlsaW5nIGxpc3QNCiogUmVtYWluIGF2YWlsYWJsZSB0byBoZWxwIGZ1dHVyZSBj
b250cmlidXRvcnMgYnVpbGRpbmcgb24gdGhpcyB3b3JrDQoqIENvbnRpbnVlIGNvbnRyaWJ1
dGluZyB0byAgQ1JJVSBiZXlvbmQgdGhlIHNjb3BlIG9mIHRoaXMgcHJvamVjdC4NCg0KDQpQ
UklPUiBDT05UUklCVVRJT05TIEFORCBFTkdBR0VNRU5UDQpDb2RlYmFzZSBTdHVkeQ0KKiBC
dWlsdCBDUklVIHY0LjIgZnJvbSBzb3VyY2Ugb24gVWJ1bnR1IDI0LjA0IChrZXJuZWwgNi44
KSBhbmQgdGhlbiAgcmFuIGEgc3VjY2Vzc2Z1bCBjaGVja3BvaW50L3Jlc3RvcmUgY3ljbGUN
CiogV3JvdGUgYW5kIHJhbiBhIEMgZGVtbyBwcm9ncmFtIGRlbW9uc3RyYXRpbmcgdGhlIGV4
YWN0IHByb2JsZW06IG1xX3JlY2VpdmUoKSBpcyBkZXN0cnVjdGl2ZSwgbWVzc2FnZXMgYXJl
IGxvc3Qgb24gcmVhZA0KKiBSZWFkIEF1Z3VzdCBGdSdzIGltcGxlbWVudGF0aW9uIGF0IGdp
dGh1Yi5jb20veXVudG9uZ2YvY3JpdSAoYnJhbmNoOiBwb3NpeC1tcXVldWUpIGluIGZ1bGws
ICBpZGVudGlmeWluZyB0aGUgZ2FwOiBpbnRydXNpdmVfbXFfcGVla19hbGwoKSBpcyBhY2tu
b3dsZWRnZWQgYnkgRnUgaGltc2VsZiBhcyB0ZW1wb3JhcnkuDQoqIFRyYWNlZCB0aGUgZHVt
cCBmYWlsdXJlIHRvIGNyaXUvZmlsZXMtcmVnLmM6MTcxMCBhbmQgdW5kZXJzdG9vZCB3aHkg
aXQgaGFwcGVucw0KKiBSZWFkIGNvbW1pdCA4Y2U5ZTk0NzA1MWUgKFNPX1BFRUtfT0ZGIHNv
Y2tldCBzdXBwb3J0KSBhcyB0aGUgcmVmZXJlbmNlIHBhdHRlcm4gZm9yIHRoaXMgcHJvamVj
dA0KKiBNZXJnZWQgUFIgIzI5NjMgLCB1cGdyYWRlZCBDb2RlUUwgYWN0aW9ucyBmcm9tIHYz
IHRvIHY0IGFoZWFkIG9mIE5vZGUuanMgMjAgZW5kLW9mLWxpZmUgKEFwcmlsIDMwLCAyMDI2
KQ0KDQoNCg0KDQoNCg0KQ0kgSW52ZXN0aWdhdGlvbiAoSXNzdWUgIzI5MTEpDQoqIEludmVz
dGlnYXRlZCB0d28gZmFpbGluZyBDSSBydW5zIChSdW4gIzQyIGFuZCAjNDMpIGlkZW50aWZ5
aW5nIGEgY29uc2lzdGVudCBuZXR3b3JrIGJyaWRnZSB0ZWFyZG93biByYWNlIGNvbmRpdGlv
biBpbiB0aGUgY29tcGF0LXRlc3Qgam9iLiBJc3N1ZSB3YXMgc3Vic2VxdWVudGx5IHJlc29s
dmVkIGluIFBScyAjMjk1MCBhbmQgIzI5NDgNCg0KDQpBQk9VVCBNRQ0KDQoNCkkgYW0gYSBz
b2Z0d2FyZSBkZXZlbG9wZXIgKGJhY2tlbmQgaGVhdnkpIGluIExhZ29zLCBOaWdlcmlhLCB3
aXRoIGEgYmFja2dyb3VuZCBpbiBDLCBMaW51eCBzeXN0ZW1zIHByb2dyYW1taW5nLCBCYXNo
LCBKYXZhc2NyaXB0IGFuZCBUeXBlc2NyaXB0LCBJIGFtIGFsc28gYSBwZW51bHRpbWF0ZSB5
ZWFyIHN0dWRlbnQgYXQgT2JhZmVtaSBBd29sb3dvIFVuaXZlcnNpdHksIElsZS1JZmUsIE9z
dW4gc3RhdGUsTmlnZXJpYSwgc3R1ZHlpbmcgQ29tcHV0ZXIgRW5naW5lZXJpbmcuDQogSSBo
YXZlIGJlZW4gd29ya2luZyBvbiBVYnVudHUgMjQuMDQgKGtlcm5lbCA2LjgpIGFuZCBoYXZl
IHNwZW50IHRoZSBwYXN0IG1vbnRoIHN0dWR5aW5nIGFuZCBidWlsZGluZyBnZW51aW5lIGZh
bWlsaWFyaXR5IHdpdGggdGhlIENSSVUgY29kZWJhc2UsIG5vdCBqdXN0IHJlYWRpbmcgZG9j
dW1lbnRhdGlvbiBidXQgYWxzbyBieSBidWlsZGluZyB0aGUgcHJvamVjdCBmcm9tIHNvdXJj
ZSwgcnVubmluZyBjaGVja3BvaW50L3Jlc3RvcmUgY3ljbGVzIGFuZCB3cml0aW5nIEMgcHJv
Z3JhbXMgdG8gZGVtb25zdHJhdGUgdGhlIGV4YWN0IHByb2JsZW0gdGhhdCBteSBwcm9wb3Nh
bCBzb2x2ZXMuDQpJIGNob3NlIHRoaXMgcHJvamVjdCBiZWNhdXNlIHRoZSBwcm9ibGVtIGlz
IHNwZWNpZmljIGFuZCB0aGUgc29sdXRpb24gcGF0aCBpcyBjbGVhci4gQWZ0ZXIgc3R1ZHlp
bmcgQXVndXN0IEZ14oCZcyBwcmlvciBpbXBsZW1lbnRhdGlvbiwgSSBpZGVudGlmaWVkIHRo
YXQgdGhlIG1pc3NpbmcgcGllY2UgaXMgbm90IHVzZXJzcGFjZSBjb2RlIGJ1dCBhIGtlcm5l
bCBpbnRlcmZhY2UgdGhhdCBkb2VzIG5vdCBleGlzdCB5ZXQuIFRoYXQgZ2FwIGlzIHdoYXQg
SSBpbnRlbmQgdG8gZmlsbC4NCkkgaGF2ZSBubyBjb21wZXRpbmcgY29tbWl0bWVudHMgZHVy
aW5nIHRoZSBzdW1tZXIgYW5kIEkgYW0gYXZhaWxhYmxlIHRvIHdvcmsgZnVsbCB0aW1lIG9u
IHRoaXMgcHJvamVjdCBmb3IgdGhlIGZ1bGwgMzUwIGhycy4NCg==

--------------N9whai1bBWnYyRbbS0PKwbaC--
