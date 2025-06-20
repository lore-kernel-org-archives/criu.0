Received: from mail-il1-f173.google.com (mail-il1-f173.google.com [209.85.166.173])
	(using TLSv1.2 with cipher ECDHE-RSA-AES128-GCM-SHA256 (128/128 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCF4130E82F
	for <criu@lists.linux.dev>; Fri, 20 Jun 2025 19:34:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.client-ip=209.85.166.173
ARC-Seal:i=1; a=rsa-sha256; d=subspace.kernel.org; s=arc-20240116;
	t=1750448077; cv=none; b=r/KyAagX20XTGbgeUO5oW/M/3UEP7OYu4861bpDShdM7mOjinLs+q3E7gOjXO5IZgJsyWQ36XSqaWMWCV62eRvvc637JVjze8yN6d9MWih7GrrEQ/Iocefe62HuwyWXtB41IBFMkFv+t1LiBAFy5z8sGN+KfERev0coOCwZgBEg=
ARC-Message-Signature:i=1; a=rsa-sha256; d=subspace.kernel.org;
	s=arc-20240116; t=1750448077; c=relaxed/simple;
	bh=9aFL/x6QyxfsBZ0dv2aydIOWVC/4yq3dS9yDbjd0W04=;
	h=MIME-Version:References:In-Reply-To:From:Date:Message-ID:Subject:
	 To:Cc:Content-Type; b=AQBWjZBCD5GKDM29519AYo4i7HVa9yA97aCiRx7DrYeae1nfz5oruRT12QN2GH5qhbiM6D8vetJM0zz7RBM6BdM8jE+Jo/GhtKjzQIyRh/v4vRnljRCf7AEYOjVRH8o2AFQAFat2po1z8stXaMNEQH8Du9v7aocXumq+zzKFV4c=
ARC-Authentication-Results:i=1; smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com; spf=pass smtp.mailfrom=google.com; dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.b=yz9RGllz; arc=none smtp.client-ip=209.85.166.173
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.b="yz9RGllz"
Received: by mail-il1-f173.google.com with SMTP id e9e14a558f8ab-3de210e6076so3385ab.1
        for <criu@lists.linux.dev>; Fri, 20 Jun 2025 12:34:34 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20230601; t=1750448074; x=1751052874; darn=lists.linux.dev;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:from:to:cc:subject:date
         :message-id:reply-to;
        bh=i2M3ahzVjlnHX8UHPYB1PSvd0oqmo2hTOwDQU2pi6K4=;
        b=yz9RGllz+KoeNv73iznBN2l8xu1B3Ve4mgbNETZOTkArJomqgiCvgDuqCuhERNO93q
         PH9u6eUmV+U0k4s9IOb4/U5O3ZuBCZq24gWUeqNThojHdny5a+TRrBYMJArM21qiJW8g
         l0j+TPfIswNMe6kGkUCNCSlN+NoNrvf+hUpun0CXZV049AOMMRR++yZ1LOAACfzwcJDA
         kRh2VTgx7HF/+3rGALY/BGZs89Allsaf36z0q2eXxK1sP2tpRo9Ebi9aKuxjo46WTZb+
         1pmR/aKAR5O8dZ1iOULNrIwEspT6cuafF+KP6p4cYsClXmJ9WWnd2uATeGhLw6q0Fm+m
         nXRg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20230601; t=1750448074; x=1751052874;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to;
        bh=i2M3ahzVjlnHX8UHPYB1PSvd0oqmo2hTOwDQU2pi6K4=;
        b=VSnfXpBLLHCLhKyJ+osiD26c9m9n5PuM0xILxSOd6Au3wSqFPjrEtzOD5xmpI34X9n
         dVOxunByWsNiMMuGheqqc3rwTXAw0jYE5HN3MezfsiFTLS9t2QBBduS6orNFtT2PgPWz
         Xbk6NSUDVRAJKnNGf6gfxPabLZysFaBMnQf/TimQLQPoNeWbPwTvYxCq4eIVMdoTcbXg
         ZLncPNhpS04jbQuu071+7Ki0IH4O1XKVLh6b+QeB5nXwu19hf+E+Q2/PAYMOurba6WxL
         RjplYKKhG6HQpW2LdKBeVBRgpDp4sr+hljDYF4LFYo57lF8E3l/RUyorv9ZaGg+Dkfy+
         +jUw==
X-Forwarded-Encrypted: i=1; AJvYcCVY0EBkNNjTCGytNRXLPAkVAO8y0V+uauhmtzzd4lGeVgEJyhkqVzyPnvzQhc+b5lIoG4mB@lists.linux.dev
X-Gm-Message-State: AOJu0Yy7044FWGEHKpFJ0iXw9B2MfLYbsRnPnwgCKS/dvB+th0ig0M5J
	87iWAIWKwZ4Utmk26yPhVcgnYAPTRBqXscT4svCwE0kVdWym8i8DQI2kluRjSjcmg9yDjd3TNoV
	uxl1nYeTzcLKx+iJ3D//ipCm0GTCNVDJEikRhGANB
X-Gm-Gg: ASbGncskq6NWYyE3lZl98gpk3mzKCk4qzpusqSykXc9L6uENKHkb4T+1qka0LPX13Ec
	/yEFfZ+KmJrKO9M3/5f54mJXfDwf83qhwHhcuuNSCLJ/BAgraIOx3wH4nnKa7K0euU7yro2+mUz
	oKpFTx/vY6/kv9BcYJ9BtKTaDWmca9RBVLKDMzSiFS37we
X-Google-Smtp-Source: AGHT+IFK8xHCEQHRu2F/EjFg1f103pV72yyAvgLEUtWN3L+k4feniO5OKCrTbE+oY6Ejwx54Gry4R6q2ZIuYX2DavNs=
X-Received: by 2002:a05:6e02:2610:b0:3dd:d66d:2a01 with SMTP id
 e9e14a558f8ab-3df0d0e2212mr260755ab.27.1750448073589; Fri, 20 Jun 2025
 12:34:33 -0700 (PDT)
Precedence: bulk
X-Mailing-List: criu@lists.linux.dev
List-Id: <criu.lists.linux.dev>
List-Subscribe: <mailto:criu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:criu+unsubscribe@lists.linux.dev>
MIME-Version: 1.0
References: <CANaxB-wB6GR1mNZb02uK49c-q_Kx4uO5i92gE81iSt9ort_GEQ@mail.gmail.com>
 <aFPvM8burGtrCg7Z@dcbz.redhat.com>
In-Reply-To: <aFPvM8burGtrCg7Z@dcbz.redhat.com>
From: Andrei Vagin <avagin@google.com>
Date: Fri, 20 Jun 2025 12:34:22 -0700
X-Gm-Features: AX0GCFuZFLlDJ3Y92FgZXt8sSgSp2498FRj1TMjbixk-k4ZrijKU7iieDkAIJL0
Message-ID: <CAEWA0a4ygYWHty7bAf3xXCpUQsHjeR4BWPu6zqJ7npjn_Q5ytA@mail.gmail.com>
Subject: Re: Optimizing C/R Image Format for Kubernetes
To: Adrian Reber <areber@redhat.com>, Radostin Stoyanov <rstoyanov1@gmail.com>
Cc: Andrei Vagin <avagin@gmail.com>, criu@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Jun 19, 2025 at 4:06=E2=80=AFAM Adrian Reber <areber@redhat.com> wr=
ote:
...
>
> > Here's my vision for an ideal image format for C/R-ed containers:
> > * Filesystem Delta as an Overlay Layer: The filesystem delta should be
> >   treated just like any other container image delta. This means it woul=
d
> >   be specified as one of the overlay layers when a container is mounted=
.
>
> Yes. The current format was my wrong decision as I was not familiar
> with how those delta layers are working.
>
> > * Directly Accessible CRIU Images: Once an image is pulled locally, the
> >   CRIU images should not be bundled in a tar archive. Instead, they
> >   should be placed directly in a directory, allowing CRIU to use them
> >   immediately without any extra extraction steps.
>
> This is not actually true. The OCI image does not contain the tar
> archive but the actual checkpoint files directly:
>
> # podman pull quay.io/adrianreber/checkpoint-test:tag73
> Trying to pull quay.io/adrianreber/checkpoint-test:tag73...
> Getting image source signatures
> Copying blob e65839d7ec1b done
> Copying config 27d63848a3 done
> Writing manifest to image destination
> Storing signatures
> 27d63848a32d24c68b131f99880411c11af6519820ef22b989a86b7f10038c79
> # podman image mount quay.io/adrianreber/checkpoint-test:tag73
> /var/lib/containers/storage/overlay/98aaf3c7dc28cfb2e79893ef952380b00169d=
cce910be48bbea1143b07ae2a0e/merged
> # ls -la /var/lib/containers/storage/overlay/98aaf3c7dc28cfb2e79893ef9523=
80b00169dcce910be48bbea1143b07ae2a0e/merged
> total 44
> dr-xr-xr-x. 1 root root  4096 Jun 19 10:53 .
> drwx------. 6 root root  4096 Jun 19 10:53 ..
> -rw-------. 1 root root  1120 Feb  1 11:11 bind.mounts
> drw-------. 2 root root  4096 Feb  1 11:11 checkpoint
> -rw-------. 1 root root   616 Feb  1 11:11 config.dump
> -rw-------. 1 root root     0 Feb  1 11:11 dump.log
> -rw-r--r--. 1 root root   315 Feb  1 11:11 io.kubernetes.cri-o.LogPath
> -rw-r--r--. 1 root root  2048 Feb  1 11:11 rootfs-diff.tar
> -rw-------. 1 root root 11276 Feb  1 11:11 spec.dump
> -rw-r--r--. 1 root root    49 Feb  1 11:11 stats-dump
>
> We currently have some metadata defined in
> github.com/checkpoint-restore/checkpointctl which we want to use in
> all three projects (podman, containerd and cri-o).

You know, maybe there's a difference between CRI-O and containerd.
I followed the steps from the containerd test to create an image:
https://github.com/containerd/containerd/blob/main/contrib/checkpoint/check=
point-restore-kubernetes-test.sh#L105

root@gke-cluster-1-default-pool-595f3f31-2wft:/home/avagin# docker
create --name test-image avagin/test-cpt:0.5 ls
c80dbf467d99a0e3a6684d6cb36d29c212a6b12bdfc9af8abe2ffe3fcb69a5de
root@gke-cluster-1-default-pool-595f3f31-2wft:/home/avagin# docker
export test-image | tar -t
.dockerenv
blobs/
blobs/sha256/
blobs/sha256/5159244823d7bfa959a4249c912ffef669c5596fcf41a866264823152b6dbb=
a9
blobs/sha256/9178f6d56b033b8221dda746c3fd9ad98552569f05e66241365ef8a722da96=
be
blobs/sha256/eca4c8bdd20acb007a5594777ace63727d2c17413a54d3a5a817e252d03909=
02
dev/
dev/console
dev/pts/
dev/shm/
etc/
etc/hostname
etc/hosts
etc/mtab
etc/resolv.conf
index.json
oci-layout
proc/
sys/
root@gke-cluster-1-default-pool-595f3f31-2wft:/home/avagin# docker
export test-image | tar -x -C test-img/
# tar -tf test-img/blobs/sha256/eca4c8bdd20acb007a5594777ace63727d2c17413a5=
4d3a5a817e252d0390902
checkpoint/
checkpoint/cgroup.img
checkpoint/core-1.img
checkpoint/core-8.img
checkpoint/descriptors.json
checkpoint/fdinfo-2.img
checkpoint/fdinfo-3.img
checkpoint/files.img
checkpoint/fs-1.img
...

>
> What I also would like to see is that we can directly write to an OCI
> image and not just first to a local tar archive and then convert it to
> an OCI image (like Podman already does today). But that requires buy-in
> from Kubernetes and changes to the CRI-API which has always been
> extremely difficult for me to get accepted by Kubernetes. The main
> problem is that checkpoint/restore is not seen as an important feature
> from most Kubernetes contributors (especially approvers and reviewers).
>
> So having someone who supports our work instead of blocking it would
> help us a lot.
>
> There is also the fear of exposing secret information which often blocks
> and progress in the Kubernetes area. Having encryption in CRIU would
> also make those discussions easier (even if the data is not always
> encrypted, but being able to check the encryption box would make
> discussions easier).

Radostin, what is the current state of encryption for CRIU images?
