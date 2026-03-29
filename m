Received: from mail-yx1-f44.google.com (mail-yx1-f44.google.com [74.125.224.44])
	(using TLSv1.2 with cipher ECDHE-RSA-AES128-GCM-SHA256 (128/128 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BCEF81A680A
	for <criu@lists.linux.dev>; Sun, 29 Mar 2026 17:46:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; arc=pass smtp.client-ip=74.125.224.44
ARC-Seal:i=2; a=rsa-sha256; d=subspace.kernel.org; s=arc-20240116;
	t=1774806378; cv=pass; b=Gjue0t80CGjdoYqrBr2g0UjLdh7zNb28pw3t5UHxPiDFyY15PjNHcOzQSeWPIH/ddAJMNuaw6TB4kcblkdmKEZYF9cuM7g6Xzp9QOoRgjKa3K6wisKO7rKMfELf1YNeQrkApJgsTBy8WeYbZuu/cwHhTi1/jt80meUMU1Z7uvVY=
ARC-Message-Signature:i=2; a=rsa-sha256; d=subspace.kernel.org;
	s=arc-20240116; t=1774806378; c=relaxed/simple;
	bh=1+ZaqE6mlQw8UGqbg/HDAHdtm9Lf28U0498X+VEdy+8=;
	h=MIME-Version:From:Date:Message-ID:Subject:To:Cc:Content-Type; b=UAtMoet9czV8pAX6HZiniBQ3hoy0nS8ZTuDrc6Y1DXzRS25iO10bt+Dked3q7R8KDhhgxUn4PjfDUOxZWikD8/toalQqlLCfdVXt3HPKCdDM00JRA6UJeYYJjiwv+xaq3gQCT3JRWoneOqR/fMjNStyX0G66Nj9L8wXR9Wg/db8=
ARC-Authentication-Results:i=2; smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com; spf=pass smtp.mailfrom=gmail.com; dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.b=S7kCgrDG; arc=pass smtp.client-ip=74.125.224.44
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.b="S7kCgrDG"
Received: by mail-yx1-f44.google.com with SMTP id 956f58d0204a3-6500040f128so2661219d50.0
        for <criu@lists.linux.dev>; Sun, 29 Mar 2026 10:46:16 -0700 (PDT)
ARC-Seal: i=1; a=rsa-sha256; t=1774806376; cv=none;
        d=google.com; s=arc-20240605;
        b=S+LAqr8iVXtnRdi04QHNDQUsOT7Ua754oh9N+htu4AxFVSmEUbPsyotRGN89JACAcw
         DO39rnRK7MtiflUOyee/0RT9toi2ehntHJRVXXI1bgP9csKlPNB/uCZW17cIpCpocvnn
         itcDcpyUrH6y+iwVuevE3fPVAv5K0fS8kZGL7TtyAs22/r8jf0Sqiy3w7Zdg0qReIbTm
         JLNnxvP0l/TxX2Jg5zkDqJ6zGwgFzTJP8JlZ6k/h+eOyAGyJt3StAb0cUVnIfH7FytSj
         sBiYmbLjUxmMf5D7QuH5fN8ZMkGyV6vHEnLzR9QhImgfZW4g1xiclhRHDUQpLiNOZOOd
         Ko4Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20240605;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :mime-version:dkim-signature;
        bh=6VH1YgB0Z3N9ZWdeqMMAoF7hlmOrttgjbH1Nj4Ery8U=;
        fh=AvBc+V7kD+pljLSsx7U0FdrQK1wZwIMXhFn7Lrd154o=;
        b=LshY54+j6eOEBaFlVXgJWLITVdHoFsXRmyk++wAVb+i4ux2OChZ7JpprTQBZ2+BKGZ
         G/qdBPrJXdOb2s3pr3/ymBtqGo8+s2kY/v0z7SbJ8GArwGD/hT8gvx81UiRAmFQ20UEx
         f9RzKPC/K72b2G1CwhLjutiTVXFXPoDx1SL7TV6NPj1xjVc1xJx5PiablNpKpLM7qW8U
         mzExecY/PrjQ9yad1IxTR6FAXNP8fsMgyGL+TE4UmIywZ+F0evdspLM6amyu6x14lTlw
         FDdcQ59PfVmjOad5EDs1sgpZH5eyu+kqDr3K0ErBLZrbo12pgvxT0JxdKwhuGmDT+mYQ
         PLFw==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20251104; t=1774806376; x=1775411176; darn=lists.linux.dev;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :mime-version:from:to:cc:subject:date:message-id:reply-to;
        bh=6VH1YgB0Z3N9ZWdeqMMAoF7hlmOrttgjbH1Nj4Ery8U=;
        b=S7kCgrDGeygy7Bx60ytudQGWAzdjP1boCmx1xE7ayvqThydnFgmj6qBue16kNi9LSS
         GZIBs2Pzx4N0e8YoCx2FVfgLEmWhUTRQq0ePKiCrdTiQQH4ROITQvFsv/pkLFeniKZ7G
         agQu5AnOC6np3Yq4rsb/SdWp92AHmyNckBGrDNW1h+rK3w8g5Eqa8eTf1BNxsM+E8ee1
         gmh+7FASW8KhfZsIiVlX6RjaOo9mu5Ralj8631G8XThwGugVHKEIgZjMMoyt88QpHoCx
         qG4lJbax6DqxmsutreYTMkasjm/GZyf5Q1GkEkL1FFTJzQ7MoIdXjL9HNv/snhfCjcjU
         t0+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20251104; t=1774806376; x=1775411176;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :mime-version:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to;
        bh=6VH1YgB0Z3N9ZWdeqMMAoF7hlmOrttgjbH1Nj4Ery8U=;
        b=Di4SgLIFmykKLKZgpBSJ+D5e3O4gdkQYDSOMIrSGaWunZmve65u2u1BHv72oG56vxr
         lbPrNZrUoChZsPpd1Hldq/o52FT35R3/JqSb7/W0NEh+taC0dFxsXiMeCp1Va7c+8k6+
         +XSy3s57Y5Ng1D76zhzpd6m3bWoWqIdtiVMYkNnFb9ODlXj0KKXM3E3SGwe6jOcC08+o
         KNlQprWWa24JQpmcp8w6kKC7H3jUO7zHi3Y4HrHq6er0HQa/IFuMdwqahEmeG9w/ki9V
         g3SYboNYq0LIKzh/yIEXF0vAJW4/lg+f0jAzfUmgLC5bgbeTHpo1n3CREPk5W7+YPDqi
         pKug==
X-Gm-Message-State: AOJu0YwlUPCaRYz8eP4q+lR1QR+hn8uwLLX2ACTIQjcCcVJq1ifV5YPu
	5NiptCTSMak4Kn+xdjui1ONtaiIPugjiaPn7u0A43PPgI6p579VpZb3OcCa3cdNOZvaSOJ3J+yk
	pQbNSHWIXlKqc+AitXrLzDslnpXD0G/a7WAPX
X-Gm-Gg: ATEYQzzhj7/BMmDkycQL7RAftqqROUVbJHKVa1KykebhPJhY1N9YaX+57PnPr5yquQl
	ZFVaYGhaID2CAyE9C15bXhXO0qDDGOJEI7wDqk8Fq3btJgCfEzrq8MsFGOSP4+USMvXwTuNOC/3
	K4+ORvNy3DjxIleHfx2J5gvqRIPXQIPNkIRWFrp1ijjWqwWpDDrXROXuFQpR537XAXhcEmatHWF
	041DGCMdACjHBc+bnVMtOcI0BcjDQts8/3+sccvrqNbpzfYpAOF38uKm1ZfE/tVqeB4lX2AQoPu
	zXoyZg1cxE46ZklqP1gG3I7hEi6+xLbA6LnW6Dkn
X-Received: by 2002:a05:690c:e731:b0:79a:ce46:be11 with SMTP id
 00721157ae682-79bde2313f3mr83841887b3.58.1774806375648; Sun, 29 Mar 2026
 10:46:15 -0700 (PDT)
Precedence: bulk
X-Mailing-List: criu@lists.linux.dev
List-Id: <criu.lists.linux.dev>
List-Subscribe: <mailto:criu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:criu+unsubscribe@lists.linux.dev>
MIME-Version: 1.0
From: Mathura <academic1mathura@gmail.com>
Date: Sun, 29 Mar 2026 23:16:04 +0530
X-Gm-Features: AQROBzCUhVtnIKNIkui9m6ahM10HE5iVouBIt_GS-JBPfMuRqDzDpPprkEee3MQ
Message-ID: <CA+QNo21TbxJKq7i5JO7LaKi2yoxnQQ9Qp-ij0rEWBap7dooqAQ@mail.gmail.com>
Subject: [RFC] Add new system call for non-destructive peek and inspection to
 posix ipc mqueue
To: criu@lists.linux.dev
Cc: Andrei Vagin <avagin@gmail.com>, Pavel Tikhomirov <ptikhomirov@virtuozzo.com>, 
	rstoyanov@fedoraproject.org, Mathura <academic1mathura@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi, Andrei,Pavel and Radostin Stoyanov

I hope everyone is doing well.

I would like to start a discussion and gather feedback on my recent
work regarding kernel interface here,
As encouraged by Andrei to do review in the criu community first
before proposing to the wider kernel community
in our earlier conversation, although initially patch was already
submitted in the kernel community two weeks ago and
some of the initial versions a month ago.

Short Description:
Evaluated Approach and Constraints:

In last 3 month, I studied various documentation, CRIU codebases and
kernel codebases related with posix queue,
deeply analysed queue implementation and related existing system call,
I tried to figure out any clean way to add feature
but following constraint I faced and reach to some conclusion:

1) In the handler of the existing mq_receive() function given below if
we add a new flag like MQ_PEEK to it as we can add
because it still has one vacant args count which make total 6 args
after adding MQ_PEEK which possible but it surely break existing
userspace code running or ABI using it, so this idea dropped out.
static int do_mq_timedreceive(mqd_t mqdes, char __user *u_msg_ptr,
size_t msg_len, unsigned int __user *u_msg_prio, struct timespec64
*ts)

2) Using ioctl () system call on the queue file descriptor and somehow
tweak the queue but it will be very fragile
or probably not work like fully non-intrusive. It may trigger
notification because queue implementation in the virtual file system
currently also does not have logic to handle this kind of invocation.
As we know ioctl is purely made to control behaviour with device
drivers and io.

 3) One other janky approach by abusing fcntl() system call to do
operation on a posix queue file descriptor and
call some function internally to copy data to user space.

Why this is a poor idea as per my thought:
fcntl() is a global general purpose system call to control file
related behavior like-
             1. Getting, Setting file descriptor flags eg
O_NONBLOCK,O_RDWR e.t.c
             2. Locking test, duplication like dup2().
Adding =E2=80=9Cpeek=E2=80=9D feature via fcntl()
            1.mixes queue semantics with file descriptor control.
            2. makes the API confusing and non-discoverable.

4) After considering various self intuition and brainstorming I
decided that the only reliable and clean way left out is
adding new system calls (but I am still open to discussion and new
ideas on these problems) and so I proceed with
adding new system calls.

Implementation details available in patch itself so I am not
mentioning in depth here-
The changes are implemented,tested for three common arch x86-64,arm64,
risc-v with build and calling runtime test
in some of arch and the final patch is available at:
https://lore.kernel.org/linux-arch/20260320052340.6696-1-academic1mathura@g=
mail.com/T/#t

Discussion points:
1) Does the current design and implementation make sense ?
2) Are there any additional considerations or improvements we should includ=
e?
3) Anything you may want to add.

I would greatly appreciate any feedback or suggestions.


Thanks for reviewing and time,
Mathura_kumar
