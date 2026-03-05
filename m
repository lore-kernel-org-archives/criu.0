Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.2 with cipher ECDHE-RSA-AES128-GCM-SHA256 (128/128 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5E591A262A
	for <criu@lists.linux.dev>; Thu,  5 Mar 2026 00:15:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.client-ip=209.85.128.44
ARC-Seal:i=1; a=rsa-sha256; d=subspace.kernel.org; s=arc-20240116;
	t=1772669736; cv=none; b=E79jV+i1T/G6Iouc52VnYSp1760BM9DfInhwrKQpSDbq+KEQF0w6BhXGfuBxzjPKwiiO1UwzuzXC7tARwqTaQj/oMP1/QBAPgqYckxxhXsI5A96hmqtnE7YOaVRccOtmLiOU6vKrQrGJZTHGJ3b+1oZl/6AY/whVWqKnhgdEMg4=
ARC-Message-Signature:i=1; a=rsa-sha256; d=subspace.kernel.org;
	s=arc-20240116; t=1772669736; c=relaxed/simple;
	bh=oD1ZD/6HP/nXTFl57YIkdx3LbG5nu9lngbzxRBW0wa4=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=kqe8OSnXkfDmdtEUBESKBS89Mnn+shT1+3RldvtIvZtjAf50dUb2jBKGESX6UAUWguoxCg7FPZMn07M8t/Swy2+Vxx3ZpP005fmW6Neyd2fMxy923SiLpTTRjsp3g653WAd8UgbqTptyrwazahlml+Cc3uvprevn1kQ+AIuIo9g=
ARC-Authentication-Results:i=1; smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com; spf=pass smtp.mailfrom=gmail.com; dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.b=DxAfJwHQ; arc=none smtp.client-ip=209.85.128.44
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.b="DxAfJwHQ"
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4838c15e3cbso67552995e9.3
        for <criu@lists.linux.dev>; Wed, 04 Mar 2026 16:15:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20230601; t=1772669733; x=1773274533; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to;
        bh=eW1HMLHLxb1c8A3SBvmOdc4iVelN6+5jzeePEBn/8lI=;
        b=DxAfJwHQnpe1veOCiQH47ftLH5A0o3s6RPosCBgTRVmqTZNxJSbceXfo30Q/Q3SCRB
         AzkgbbrDjBQ6FEXIanPSrL5jmJ6fXNNXZwvi/Y0lvtlh5bvObz5QiW+OfIJQ8gGkXtnV
         CB+cLeekzs/AINtYKs/7Gc5Z5Z7BTrogm/CvBKjF5gdxaWHTHrJEfE3LrYZyUlqTbk4N
         M/9nOuFrnIE4jgAqU5Ut2bZy+qll+IgZzYv0WDmAWpu9z55IJ48hteaqHRempUyw8xpw
         h9M7xF+mOcBZgOhLs6IFlubvvceJyIkLIrHKoIn6PQizQEO8mgagIWKB5UACwgtSvK+r
         rPEQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20230601; t=1772669733; x=1773274533;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to;
        bh=eW1HMLHLxb1c8A3SBvmOdc4iVelN6+5jzeePEBn/8lI=;
        b=SL4u54COU+5nNnLD0pSd4YrLzwtoNcMPbktz49QF3fxUv+OW1h8Y4RqDNhn7oJHcgY
         a1ptgA2+T2qrDCIfMcyuGumKLbXBUEevbxCltnQyd3hd7jL7pDxKDOG1hL1QFOH78Wvz
         828XOQDqptE86+7xkflGKNeoMydOz2aGNLGLAfEGP06EimaYBKAmmJ8qBH0L3Rfio/Yo
         Os6+l01Nu9FllVQRw1Tl3ifLBToX1bESkDo7TGg12VXj1ipdYzLlknIybUNRH51r0JRU
         oviKCpJWM/3sN0UHwFg72A4szj53eHT1OILYJGxpiJTn8D3o9UfrqSvXm4hVea5qws1Q
         LLMA==
X-Forwarded-Encrypted: i=1; AJvYcCUDbP4D+CEDKAJAsBFvUVcDse8owoVoTvg1Qup6dF1dsix966C9HVEWwo0xh2J+Gmu7ZfpH@lists.linux.dev
X-Gm-Message-State: AOJu0YxRhmHFASaZH8KhSJ1fEJsZBtTyUqQaS3/f21/w5QL2ryay0Tdg
	E0R5v2GrFx/eg7D/CWLr8DbSNtB9FplLA5d8Mrw1+OEC0R5EidSEmGUR
X-Gm-Gg: ATEYQzw/5e4X4N7QlzgdD3cBfoxSSrVLC+TN8e82hWpK6zZcChU9bGrPXiT8pLmGKyw
	w6UqTyg1UZPihNX7i0XRzTgIqSo6oz9lb09kBJ2weD5u74dwdJwtHCw8Mn04JQogA9XxdpJ4TVl
	4wEgY1cIZmD65irouGNz3gIe5IYFgGSu+Xi0pRZGDnhm/CS/1GLz3BgFWMOvGEiyru42u+vm1A7
	ZUPbIK48L1KfOla2wI8JboHjOIhuXDQUbQ5TNC6dzaSC+WBcCyK47NtaDhglt+WfovNww2saiHI
	TUP67oFV+0kKHMecFtQN+x7Hgfms6IOjUzoYtgt2QXxQrn7IuwPnyTTJYh4VvA/OYI7MtaN8IeC
	NtElr9ImBqzlbduI3ogtenGP8KifAZLnaAv2GNpFYXK6WDARZtysI5kHG2rxrvyeRU4i/bwnCUy
	sST+pqeLZRWbiQ39ctkqA=
X-Received: by 2002:a05:600c:6217:b0:480:39ad:3b7c with SMTP id 5b1f17b1804b1-48519888c8bmr70433095e9.16.1772669733019;
        Wed, 04 Mar 2026 16:15:33 -0800 (PST)
Received: from localhost ([212.73.77.104])
        by smtp.gmail.com with UTF8SMTPSA id ffacd0b85a97d-439c2f8c0e7sm13884101f8f.29.2026.03.04.16.15.31
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 04 Mar 2026 16:15:32 -0800 (PST)
From: Askar Safin <safinaskar@gmail.com>
To: alx@kernel.org
Cc: avagin@gmail.com,
	b.sachdev1904@gmail.com,
	brauner@kernel.org,
	criu@lists.linux.dev,
	cyphar@cyphar.com,
	jlayton@kernel.org,
	josef@toxicpanda.com,
	linux-man@vger.kernel.org,
	miklos@szeredi.hu,
	ptikhomirov@virtuozzo.com
Subject: Re: [PATCH v3] man/man2/statmount.2: Document STATMOUNT_BY_FD
Date: Thu,  5 Mar 2026 03:13:37 +0300
Message-ID: <20260305001337.3323169-1-safinaskar@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <aahG1Mb0oRBEG6sy@devuan>
References: <aahG1Mb0oRBEG6sy@devuan>
Precedence: bulk
X-Mailing-List: criu@lists.linux.dev
List-Id: <criu.lists.linux.dev>
List-Subscribe: <mailto:criu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:criu+unsubscribe@lists.linux.dev>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Alejandro Colomar <alx@kernel.org>:
> Is this the same as a "mount object file descriptor" as describer in
> fsopen(2)?  If so, we should use the same language, I think.

The term "mount object file descriptor" is probably confusing. In fact
fsmount simply creates detached mount and returns O_PATH fd, referring
to the root of the new detached mount. (Note: I'm talking about fsmount here,
not fsopen.) This fd is similar to what open(O_PATH)
creates. So probably we should just replace this "mount object file
descriptor" in fsopen(2) with "O_PATH fd".

The only difference between fd, returned by fsmount, and normal O_PATH
descriptor is that fd, returned by fsmount, has FMODE_NEED_UNMOUNT flag
on file description:
https://elixir.bootlin.com/linux/v7.0-rc1/source/fs/namespace.c#L4495 .

This FMODE_NEED_UNMOUNT means that when we close fd, the mount is unmounted.


This statmount patch refers to any fd inside mount in question. I. e. any
fd referring to any file inside the mount. This may include O_PATH descriptors
and, yes, descriptors returned by fsmount. So, current wording in this
statmount patch is correct.

-- 
Askar Safin
