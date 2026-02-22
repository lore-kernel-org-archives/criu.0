Received: from mail-pg1-f194.google.com (mail-pg1-f194.google.com [209.85.215.194])
	(using TLSv1.2 with cipher ECDHE-RSA-AES128-GCM-SHA256 (128/128 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8E532253EC
	for <criu@lists.linux.dev>; Sun, 22 Feb 2026 14:51:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.client-ip=209.85.215.194
ARC-Seal:i=1; a=rsa-sha256; d=subspace.kernel.org; s=arc-20240116;
	t=1771771919; cv=none; b=g/3GXUONvSEU5graZnKaRHm+AIzeZa6l2RpaULrjcJGfXfv7GsrUO6MS/7Fv28ojGG870DnjKicIE5FGK12lMlt5zst/jCpFfyT1UagLoNdQDuQ0xRPhpd6q8klZPwsVhIW2u4WNz3ltOadNUcdc9dNeAcINeO29hMOGfrtyGVw=
ARC-Message-Signature:i=1; a=rsa-sha256; d=subspace.kernel.org;
	s=arc-20240116; t=1771771919; c=relaxed/simple;
	bh=qxOa/+ySLuZsrDUoMa2DY158V+RStp1V8CHvuC+P20g=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=D1VHeWV2tQLcPVfhmDwpBVUVddRuE6h1oZcXTOUeCq/7DMSntX9KlNoFlyoeOvqZDg/RNo5rY+IJCgyGKy9k/jM+aFMNmtGF62enddhTLw4145CQs/3KIkLFgvqa6fDkEA0vC2j3AWRXxZyPzye+Q/9Gc9M/oBFSbRwDwULRdUI=
ARC-Authentication-Results:i=1; smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com; spf=pass smtp.mailfrom=gmail.com; dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.b=FFiUcmZN; arc=none smtp.client-ip=209.85.215.194
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.b="FFiUcmZN"
Received: by mail-pg1-f194.google.com with SMTP id 41be03b00d2f7-c7059b9df33so1517272a12.0
        for <criu@lists.linux.dev>; Sun, 22 Feb 2026 06:51:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20230601; t=1771771918; x=1772376718; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to;
        bh=q9kYC+tuAt7H0aOBGL2dyMpGPo/taxpQ6rquH0gbvpg=;
        b=FFiUcmZN8CAbazVfN+nVcQ6Ck0x1LipRPMFSX0xvW/nHjC4LpAfblTfKlAkMsqQjpn
         c6/RX+uvaDsf8xhgzWxYnyLG7n03l3M+VVfj0ILvL0dcR+B3YSFQoAaf8I5TVT0wi8Et
         DzxY9g5ghOm8Pux2QDc38kkj5pMDoRlnPLZaQjOlSKNkspcLzO/hDxVOIkJveo3DRpd2
         Y1JFNBa28LMJGB3/KURVys4sU8PXVAOsCKCgQLCUgEdUIXhVZaE/WP+dXSHP9SJw35El
         CoNMyuOIHiTDPb2EmRMS7V0j6jZcUd22zOiUMQBPtRNZfz4UashIrXPHA40wRTZkK1cz
         qIJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20230601; t=1771771918; x=1772376718;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to;
        bh=q9kYC+tuAt7H0aOBGL2dyMpGPo/taxpQ6rquH0gbvpg=;
        b=Vy5pOGL5tL6CqCBvxJIwR7B9p3uMVcLQm8GjImT/OIZ1xQeK1+QUdf2+JtSpan6jdB
         ffOJUk3y3aD2s/beE4Nz3Ebtc2FOUMiwmzrjxX3R3YwOWeTvH6bxb9LnLZlO38+QHaNS
         1PIANIyYyitPcoPmlR70SiwKxl2KrgCaiWfpUfd6ZSRB0PFEqPDjka2kkLiotW6/bQ6A
         7uj6TuUlrACcIYI9emDIbMcgG6sxHudSpByeUW8ekUra3fDolwjr+t7xR0+0tMg/gwsl
         u6HZ48NR9k7+iIAweuqcSeuPoRr1m2ilhthQNLbrUobxbb2jBPj2KG0DkzTJvqEiQ6VW
         zg+A==
X-Forwarded-Encrypted: i=1; AJvYcCVLAcIFyjtJIp4dC6DWG4QhZnE7alNMrD4iET7ZQPYvGFuByJp3dgx02XpfBcER/ULd9jtV@lists.linux.dev
X-Gm-Message-State: AOJu0YzP73HVt0AuGBLYNw2W10SrWajDZHDUDPZk645KeYqoT127KhBR
	sA94fklIaeygunY111SW+8ztI3vO/eYjXq3r3czTN7moWWv4VtYwBSTp
X-Gm-Gg: AZuq6aJlxMWpQzjoLK5FDYksgiGs0xbcb/FeO3AkZyOSgn6xi1nEzi4md2u8UU0U8b6
	vhuyKWiBjl0QSPGuMDTV4DZ9W3DMiiKNzcBcz/tGnewBGOizPLRMPCJeGU3Ko2qgstZ68Ov6OXd
	63pYjEo2ysTABHgbRh6BfSVJf2DJaNM+1omfmJaA4S+8lwBMjH7DK1mAGM7KRFTyKqLNaylDAFP
	1qtg2vdIbfZQbnG0quPuj3wcbCkBWujzOaTxVP8jNXyezkuR8b/QTQVBht3O1nQfHtDaA87hA/w
	8oDvEEypwgBNPYeQ7VtGgNfejMao7aJzfNzeTVatERLhImKlynGL975nryUcmOMB822w/TCsiQv
	7GLIVJsP0XCxoBEnYOxvrJU7OiMZMgyCYY6Gusv1rr9hC7jBaCsjcTypXy4EDGZRLZggyN4/yeY
	hq+Wm4eq8PWHQfaVPArSek8QeA/9kB/FtySh8ACge9lEq15h9OrC9l6Wc=
X-Received: by 2002:a17:902:d48c:b0:2aa:f5b4:9a2e with SMTP id d9443c01a7336-2ad5f7349eemr123993805ad.11.1771771918037;
        Sun, 22 Feb 2026 06:51:58 -0800 (PST)
Received: from fedora ([2405:201:3017:184:52f5:ed80:f874:1efc])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2ad7500e02asm45355415ad.56.2026.02.22.06.51.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 22 Feb 2026 06:51:57 -0800 (PST)
From: Bhavik Sachdev <b.sachdev1904@gmail.com>
To: Alejandro Colomar <alx@kernel.org>
Cc: Bhavik Sachdev <b.sachdev1904@gmail.com>,
	linux-man@vger.kernel.org,
	criu@lists.linux.dev,
	Andrei Vagin <avagin@gmail.com>,
	Pavel Tikhomirov <ptikhomirov@virtuozzo.com>,
	Jeff Layton <jlayton@kernel.org>,
	Miklos Szeredi <miklos@szeredi.hu>,
	Josef Bacik <josef@toxicpanda.com>,
	Christian Brauner <brauner@kernel.org>
Subject: [PATCH v2 04/10] man/man2/statmount.2: Document STATMOUNT_SB_SOURCE
Date: Sun, 22 Feb 2026 20:15:54 +0530
Message-ID: <569933a8b526b89d35e84d5f0af42c7a4711b97f.1771771560.git.b.sachdev1904@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1771771560.git.b.sachdev1904@gmail.com>
References: <cover.1771771560.git.b.sachdev1904@gmail.com>
Precedence: bulk
X-Mailing-List: criu@lists.linux.dev
List-Id: <criu.lists.linux.dev>
List-Subscribe: <mailto:criu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:criu+unsubscribe@lists.linux.dev>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Document STATMOUNT_SB_SOURCE flag and the corresponding field introduced
by it. This text is based on this commit message [1].

Link [1]:
<https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git/commit/?id=44010543fc8bedad172aa5b6c43480e5d2124497>

Signed-off-by: Bhavik Sachdev <b.sachdev1904@gmail.com>
---
 man/man2/statmount.2 | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/man/man2/statmount.2 b/man/man2/statmount.2
index 29080246b..f7a2feff9 100644
--- a/man/man2/statmount.2
+++ b/man/man2/statmount.2
@@ -51,6 +51,7 @@ .SH SYNOPSIS
 .B "    __u32  mnt_point;"
 .B "    __u64  mnt_ns_id;"
 .B "    __u32  fs_subtype;"
+.B "    __u32  sb_source;"
 .B "    char   str[];"
 .B };
 .EE
@@ -112,6 +113,7 @@ .SS The mnt_id_req structure
 STATMOUNT_MNT_NS_ID	/* Want/got mnt_ns_id */
 STATMOUNT_MNT_OPTS	/* Want/got mnt_opts */
 STATMOUNT_FS_SUBTYPE	/* Want/got fs_subtype */
+STATMOUNT_SB_SOURCE	/* Want/got sb_source */
 .TE
 .in
 .P
@@ -268,6 +270,12 @@ .SS The returned information
 buffer that contains the string representation of the file system subtype.
 This is particularly useful for disambiguating FUSE mounts.
 It is a null-terminated string.
+.TP
+.IR smbuf.sb_source " (since Linux 6.13)"
+The offset to the location in the
+.I smbuf.str
+that contains the source of the mount.
+It is a null-terminated string.
 .SH RETURN VALUE
 On success, zero is returned.
 On error, \-1 is returned, and
-- 
2.53.0

