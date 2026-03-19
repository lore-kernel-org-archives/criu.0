Received: from mail-pg1-f181.google.com (mail-pg1-f181.google.com [209.85.215.181])
	(using TLSv1.2 with cipher ECDHE-RSA-AES128-GCM-SHA256 (128/128 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09FBE3630A2
	for <criu@lists.linux.dev>; Thu, 19 Mar 2026 07:13:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.client-ip=209.85.215.181
ARC-Seal:i=1; a=rsa-sha256; d=subspace.kernel.org; s=arc-20240116;
	t=1773904432; cv=none; b=Rffd9AnY6DKlK0op2ViZMyLwn+0t/SZMtpaq276+Qx0hYjWOxMi7bu6pv4AjntzgUBP3JiSnKx8Ei1cId3Ld5X0NWUoW2KMWcymwq8HlSAbplQjJ3zUesUFQ8VneoaQK4UJ1obKRZVb+fDStMvXYMAAnGIAymRrO1diB93yAli0=
ARC-Message-Signature:i=1; a=rsa-sha256; d=subspace.kernel.org;
	s=arc-20240116; t=1773904432; c=relaxed/simple;
	bh=KJnSjjvDT74umyqQezpHGb1vBfI1kL2Cz9KWIJkjwOs=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=Yd23PtTTxUpsnZbJwffzAkIC/HrdPbB9iDahjj9ULJ9aIYU3uTtcnnjRtRPvNV/kwVnkiFn0iyjix/327T5LPVtJ8+kmc+Xo12iwLzYmqqv+BEdabZfaTtHmrDjwUG6+Qam3VYnIkuRYWK10+n5QGVWlhfe1ag0R06Gk6+irxew=
ARC-Authentication-Results:i=1; smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com; spf=pass smtp.mailfrom=gmail.com; dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.b=kKxZHeGe; arc=none smtp.client-ip=209.85.215.181
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.b="kKxZHeGe"
Received: by mail-pg1-f181.google.com with SMTP id 41be03b00d2f7-c741bd1ad11so293505a12.1
        for <criu@lists.linux.dev>; Thu, 19 Mar 2026 00:13:50 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20230601; t=1773904430; x=1774509230; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to;
        bh=AqLC/Q/6AnbyfZxBHKNRJpt5IAyIo5oHhTfkj/Bf6oU=;
        b=kKxZHeGeA83RMXHrjjbKEYH76NVRnsX2Fgu9xiRmRJP9hFZxnY9eKJGksPEvw7uKNY
         OBY0QjIpcRWAl7gWobnRbWtnkdm0gZl4HWVr+xw8HqNjTmpetHNKZjkCVJbuajvWj5ak
         KMsseAp0JmyaLtgGKJnWMvA05+CynvjWbifaWMnjNsbgj3yo2NYm51P2aZonm5nYI9E1
         3CVgdTORCCIQihVXgMZrbo030bxxxUKH0NK4JDZgwf0Iw/b7Y/jy7xd5S8Yb8gk1PkqS
         8oOjJd+HYDogmgtjRthK9uZfjob4zEHYksHM1i2FacEtuLciFQjjdxz/E3KX34tjDeBX
         9ZIg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20251104; t=1773904430; x=1774509230;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to;
        bh=AqLC/Q/6AnbyfZxBHKNRJpt5IAyIo5oHhTfkj/Bf6oU=;
        b=aCC/BRwlL8W4sSWpzSRt6RIGWSGn+iGD+t4/E6pWGceZBvS19porYDxJYSKL4ngnBa
         NcUM3+8Qbhk7eKqUnsqaSdFavcVBsljCxpN81EjbkVmJjyM3OxlZ7VaEcBKF65Wi7LyJ
         gQTz5nDIAKhhwsFKM+8kBOoyBIsKZFSfDh90/Uc66ZuvxOAjTJqyKAztVTbP767slyT+
         kz9qk89Df29+pwKVQPsgDJ++Nt6WXubJvmnEgZyx3iJ13fLjZhLdkCA649onUYkupckS
         v3muPLfYNyhCGApks7lR237exddxDF5HHoWdPMoKhM+xp4Nj6iEqMaouC2i5GyE8hAjK
         hv4g==
X-Forwarded-Encrypted: i=1; AJvYcCU7MEl8R4KcMiTLGzA6SVXrSNDioK4NuhnWGsUcU6zQUQscSRyk9TSLcB9ITrSE0CHX73oX@lists.linux.dev
X-Gm-Message-State: AOJu0YwWmZ5SmiJQuuUm0/cH6wJK11dwDsnD2bFsNHcicr4EhJiGghQB
	vI0dKnodXPZz06OwsCbbt898EpDMit0EFHL4flv4PzQIM5Me1GDxZs1dvwakDWGOKtc=
X-Gm-Gg: ATEYQzyhUpK5/Jf3qPyXGtqXAt3+fzWMQsAx4D6TCl23JSAJ/i+tv1l0QrEiDhkld/8
	6pUI/mFZaqlehJZmpqMjcxGfEyAjvVUGnmaYaWsXg2ldmxzzJNwo1XTTu/A11qmoaJbO0P7hcY5
	RFuYZmZiMLquSCBoegAUWXIW8lOzjBywokKH6SqPEmje0wnO/hHuIwkGDJYT3rdBY14YIbDJCZY
	Wq/YKE8tXfjEuH0+kSrsvQiD5QljdIWlU1k7emDZ2E2eMzYJFmMb/qqvbe5TmbYn8Uo/jAHJYnq
	PVEdwR6djthheIAhEzcIXAGcfjpOMtpjoXxyZG69Cu2/oMpCH6kqPd/6pxVf0j6zHxQO7QncJBI
	Nyl3SfC3fYj+XPXv7XuFVZI/KTIYPfm+boXVia1WaBXo8PSiUWVR49t3leg8VoTtaptNdHtTOvb
	rvfHMttFqeegW5wYlTq+WKh3P0JK81RUpazeELZAWRP2zXh4LghOFL0g==
X-Received: by 2002:a05:6300:2289:b0:398:7667:b2e6 with SMTP id adf61e73a8af0-39b99d01a1emr6352918637.5.1773904430388;
        Thu, 19 Mar 2026 00:13:50 -0700 (PDT)
Received: from fedora ([2405:201:3017:184:8df:188f:bb44:232b])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-c741e0b31fasm4583442a12.5.2026.03.19.00.13.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 19 Mar 2026 00:13:49 -0700 (PDT)
From: Bhavik Sachdev <b.sachdev1904@gmail.com>
To: alx@kernel.org
Cc: avagin@gmail.com,
	b.sachdev1904@gmail.com,
	brauner@kernel.org,
	criu@lists.linux.dev,
	linux-man@vger.kernel.org,
	ptikhomirov@virtuozzo.com
Subject: [PATCH v2 2/2] man/man2/statmount.2: Fix incorrect naming of STATMOUNT_MNT_{UID,GID}MAP flags
Date: Thu, 19 Mar 2026 12:39:12 +0530
Message-ID: <4f6135c8b84b8b291a7145a72f216e77f8cf0103.1773904035.git.b.sachdev1904@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <abnzrP7a2ci_dG4j@devuan>
References: <abnzrP7a2ci_dG4j@devuan>
Precedence: bulk
X-Mailing-List: criu@lists.linux.dev
List-Id: <criu.lists.linux.dev>
List-Subscribe: <mailto:criu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:criu+unsubscribe@lists.linux.dev>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

STATMOUNT_UIDMAP is actually STATMOUNT_MNT_UIDMAP and STATMOUNT_GIDMAP
is STATMOUNT_MNT_GIDMAP.

Fixes: 9968ead5 (2026-03-05; "man/man2/statmount.2: Document STATMOUNT_{UIDMAP,GIDMAP}")
Signed-off-by: Bhavik Sachdev <b.sachdev1904@gmail.com>
---
Hey Alex!

Found another mistake while replying to your comments!

Thanks,
Bhavik

 man/man2/statmount.2 | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/man/man2/statmount.2 b/man/man2/statmount.2
index 78b6e9be..b6d9dc2a 100644
--- a/man/man2/statmount.2
+++ b/man/man2/statmount.2
@@ -355,7 +355,7 @@ .SS The returned information
 The number of uid mappings applied on the mount.
 If
 .I smbuf.mask
-has STATMOUNT_UIDMAP set and this field is 0,
+has STATMOUNT_MNT_UIDMAP set and this field is 0,
 then uid mappings applied on the mount
 cannot be resolved in the user namespace of the caller.
 .TP
@@ -372,7 +372,7 @@ .SS The returned information
 The number of gid mappings applied on the mount.
 If
 .I smbuf.mask
-has STATMOUNT_GIDMAP set and this field is 0,
+has STATMOUNT_MNT_GIDMAP set and this field is 0,
 then gid mappings applied on the mount
 cannot be resolved in the user namespace of the caller.
 .TP
-- 
2.53.0

