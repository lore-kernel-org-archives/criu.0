Received: from mail-oo1-f42.google.com (mail-oo1-f42.google.com [209.85.161.42])
	(using TLSv1.2 with cipher ECDHE-RSA-AES128-GCM-SHA256 (128/128 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 936622DA74B
	for <criu@lists.linux.dev>; Wed, 18 Jun 2025 23:58:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.client-ip=209.85.161.42
ARC-Seal:i=1; a=rsa-sha256; d=subspace.kernel.org; s=arc-20240116;
	t=1750291118; cv=none; b=gixOjumh2q86asn5edP9j7fGf29pOKF5jqf1wlhJgiXyataODbc8S4sSBxiFv3xgoC+L6pJ/kmTePe6/6pCvLXWxAfbXPSz9aj5BmiNHiQmHAEHFK8e9C2WcWI8aVBIBp0+xpI483H/xTggjW2Id+bh+r5suXNYfWS70oXEOdpc=
ARC-Message-Signature:i=1; a=rsa-sha256; d=subspace.kernel.org;
	s=arc-20240116; t=1750291118; c=relaxed/simple;
	bh=6Ueg1XQLenKJKo4w7/OknmqzafbQqej1Mi9mW9zlGd8=;
	h=MIME-Version:From:Date:Message-ID:Subject:To:Content-Type; b=m47tsFarrCC5N53s2btJ4srxRFXzIX4ZLSgkY+M2vYanAzDU3BkNQlTv0zmVl+GY9PJuxC3SrH4L11Bf3D5wsPS+kd+N4NvvYZAmRjTgzpTpDytds2QZLMxIkR2w6fv8bouafh+XhRnIyRD1kU4FNcbZM1hSurgE/e+yYjdIZPc=
ARC-Authentication-Results:i=1; smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com; spf=pass smtp.mailfrom=gmail.com; dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.b=PPqvu+Mk; arc=none smtp.client-ip=209.85.161.42
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.b="PPqvu+Mk"
Received: by mail-oo1-f42.google.com with SMTP id 006d021491bc7-605ff8aa9d2so61397eaf.0
        for <criu@lists.linux.dev>; Wed, 18 Jun 2025 16:58:36 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20230601; t=1750291115; x=1750895915; darn=lists.linux.dev;
        h=content-transfer-encoding:to:subject:message-id:date:from
         :mime-version:from:to:cc:subject:date:message-id:reply-to;
        bh=Olka8V7tfE+TBrrZNbEYphI7c5yDWfgej9BDq0S2F3w=;
        b=PPqvu+Mkirb0fQVpOa0rRBfvyf50PCBEUnWsf2YfTvJCmi8QeW/ve0DF361EI74GG0
         cJsLETwrKCyFybVolDYmvxl3mZ+U4vBhvMPenjbnahizhOMjC14Mz41P4gKyb+dtPCiy
         KWRE2qxOwRebCWK52aSbAFdhZMq2VuF74h6zIr5j66nQxgm0svNhSzsWVWC6XIUKCLki
         7wwivGhJ1Cq8TcrD723lb1l/Eyuy4xmaQ7aS+VPEW5UvmYMrAQbTfmhKJaUq2nyonWUF
         7+fTVecBjVJD8+VOo1CSGpLkTNW6s1An4DtmUafZDeaBUHGzExV09Mx1eh8Nu/aqczFz
         e5Ag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20230601; t=1750291115; x=1750895915;
        h=content-transfer-encoding:to:subject:message-id:date:from
         :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to;
        bh=Olka8V7tfE+TBrrZNbEYphI7c5yDWfgej9BDq0S2F3w=;
        b=RMv00F/WoVfCJSWHHDblfyzs44FFgjYJZuvZMGq+7qzS8akzBmd2ZfTZg9vStOcmFb
         qPVzNBMB1h64W/OTNeojL1DLwqIMeFfF6pAhLMWzqNGp3SUVdCz/3zgEpYHk6Ar32CKu
         yIy1AqTgQ0nft/HNB5siezmplskMHOeeU+qXO7J2msEDICUPT3W4svXHiJjs9KQIc7DQ
         AFyz2YmeCVzIHeHHMSIfPKF+u02WwJebq41RMX/J4VityBvCHJHqt0Z2bP4T+aZGyNfj
         aTYmk2LfsGZMZHwfgX8eBnHwuC82DD3+MCUJKOxZioEYpAQXAEqGnndIhQVLpiXdz6fS
         LbHQ==
X-Gm-Message-State: AOJu0YyYbvCifseM8AkCu8Bmju5jM5LOCxXPBvps8s8am7yW+0T7Bcyy
	EbRWdHt/AHsLxhKIDc1DROBvho62yUzXG7CwtvZYCdhC0GBoG7N9fIYDARTguWvo7riOwRC3Y7X
	whdIRmHHmgzBXg/pertKg2hA1zNRfvg4OmJO6
X-Gm-Gg: ASbGncurM2gZWHRoosjRFfSnzcslzdbJXU04w5kq0Zt1JYUy6ozp/i2leXxOxLD62kh
	56u+p0NeQ3QX2HAMgzkbksSAmbEq4GOFy65hhh+pop4MWkl75kqR+qN2b2cl6fzod4AoIPrwLWY
	ZaMO+qObK1PDUOXHX76Y7LCS25Dme3eAk2LRP8md19dcTUmEx2EBNbsPk=
X-Google-Smtp-Source: AGHT+IGVBB9z5CU6UpSKtcvfBuonH87pEtLXy4ekvNqYGOksW0mUUSSHOc3Wf+iFQz3IK8kb9xMsHJm/BE1oE5bxhIQ=
X-Received: by 2002:a05:6820:1b85:b0:611:48b:b6e2 with SMTP id
 006d021491bc7-61110f41b88mr11536285eaf.7.1750291115221; Wed, 18 Jun 2025
 16:58:35 -0700 (PDT)
Precedence: bulk
X-Mailing-List: criu@lists.linux.dev
List-Id: <criu.lists.linux.dev>
List-Subscribe: <mailto:criu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:criu+unsubscribe@lists.linux.dev>
MIME-Version: 1.0
From: Andrei Vagin <avagin@gmail.com>
Date: Wed, 18 Jun 2025 16:58:24 -0700
X-Gm-Features: AX0GCFvuNGYN05Zhdg_-4criG3J1rKjXaY2VQr82LQ_DALeUAgV0HnSeow9Hp_8
Message-ID: <CANaxB-wB6GR1mNZb02uK49c-q_Kx4uO5i92gE81iSt9ort_GEQ@mail.gmail.com>
Subject: Optimizing C/R Image Format for Kubernetes
To: criu@lists.linux.dev, Radostin Stoyanov <rstoyanov1@gmail.com>, 
	Adrian Reber <areber@redhat.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi everyone,

I've been spending the last few days diving into checkpoint/restore
(C/R) within Kubernetes, specifically focusing on the restore process
and the current image format.

I found the current container image format to be suboptimal. I've
examined containerd, and I suspect CRI-O has similar issues.
Essentially, it's a container image that encapsulates a
checkpoint-restore archive. Each container start requires multiple
unpacking steps:
* Extracting the C/R archive: This yields two tar archives=E2=80=94one for =
the
  filesystem delta and another for CRIU images.
* Applying the filesystem delta: We need to mount the container's root
  filesystem, then extract and apply this delta.
* Restoring the container: Finally, we extract the CRIU images and
  proceed with the restore.

I believe this format, with its nested tar archives, leads to a
significant amount of time wasted on unpacking, which directly impacts
performance.

With the growing interest in using C/R to optimize application startup
time. I've run some experiments. My findings indicate that the current
image format significantly reduces the benefits of C/R, and in many
cases, restoring a container from these images is actually slower than
starting it from scratch.

Here's my vision for an ideal image format for C/R-ed containers:
* Filesystem Delta as an Overlay Layer: The filesystem delta should be
  treated just like any other container image delta. This means it would
  be specified as one of the overlay layers when a container is mounted.
* Directly Accessible CRIU Images: Once an image is pulled locally, the
  CRIU images should not be bundled in a tar archive. Instead, they
  should be placed directly in a directory, allowing CRIU to use them
  immediately without any extra extraction steps.

Thanks,
Andrei
