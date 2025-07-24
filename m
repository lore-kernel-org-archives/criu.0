Received: from mail-oa1-f48.google.com (mail-oa1-f48.google.com [209.85.160.48])
	(using TLSv1.2 with cipher ECDHE-RSA-AES128-GCM-SHA256 (128/128 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01D2E22E406
	for <criu@lists.linux.dev>; Thu, 24 Jul 2025 20:03:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.client-ip=209.85.160.48
ARC-Seal:i=1; a=rsa-sha256; d=subspace.kernel.org; s=arc-20240116;
	t=1753387382; cv=none; b=YAUrPG19ox3UA0C35ZI5kpJk2W918qKxTGjRB/jT9pOOmEYaZ/8HtRa8XWW2dXWFCNddywrKhqwDqF3l/UdznXojRjonic7RAP+hM9cyifcegyfiG+KjsVGHVgFs2uhv/ff05uqHY27NdQR4oBSS1u5Jvmb4VrACE/vmTTbrdPw=
ARC-Message-Signature:i=1; a=rsa-sha256; d=subspace.kernel.org;
	s=arc-20240116; t=1753387382; c=relaxed/simple;
	bh=SNV2ZucN+Q1Y8ewyvUY7RD5mmK5kS0ErsQsL+X/B/Qc=;
	h=MIME-Version:From:Date:Message-ID:Subject:To:Cc:Content-Type; b=fUiDuV4yGu4ZsTNMbFECVZ+h+JdWkHddb+Xin15xUDNFANxwoW0a4RYXnp28hhCqpkI696+oWKI3uIBkmj7HjsUERQWoid4sDWMp1zmdrHHBlbJ3r2cGZdpIMJRzcfiTA+UFlvZxKCsJDHD9U0PYmbw8tK3yOIM4n74KfoZdMWI=
ARC-Authentication-Results:i=1; smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com; spf=pass smtp.mailfrom=gmail.com; dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.b=burxVDSI; arc=none smtp.client-ip=209.85.160.48
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.b="burxVDSI"
Received: by mail-oa1-f48.google.com with SMTP id 586e51a60fabf-2ebb468cbb4so1077584fac.2
        for <criu@lists.linux.dev>; Thu, 24 Jul 2025 13:03:00 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20230601; t=1753387380; x=1753992180; darn=lists.linux.dev;
        h=cc:to:subject:message-id:date:from:mime-version:from:to:cc:subject
         :date:message-id:reply-to;
        bh=SNV2ZucN+Q1Y8ewyvUY7RD5mmK5kS0ErsQsL+X/B/Qc=;
        b=burxVDSIavXdswT0gfLtThs13P1jPnKeA9VFpC+gZPFzYbdxgtsKO405MbUHNhMN6m
         IK+ky0EJcb/E/3srk27/B6kqcVxNfmA3wYeo6hoRr0/7/kZtRti0OVd3Teg3p2O8GVfl
         W6V0xQxkiuVd7+ju71FuAiuzLA4n9piSo+2L7YMqDrNjBD6LEBbAWMnMnTK88ALztfa/
         I+0XrEEE0VEsNgC3fBUs8ulwklS+yMbfJkGqdagwOtZuyWMNq5qIDtXAd5fOQJ30gpc9
         eYjGZ1xDSey6+y8mzVlpK5347MltiRS/TN1pAZlVCqKcNcojXLJc2Gwmt8aQVJgEM+sl
         peVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20230601; t=1753387380; x=1753992180;
        h=cc:to:subject:message-id:date:from:mime-version:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to;
        bh=SNV2ZucN+Q1Y8ewyvUY7RD5mmK5kS0ErsQsL+X/B/Qc=;
        b=uMb5KeR5t5fILjBE+cj9R7zUxMEl3EEi5ELvBzrM6sgi5L3wtPyDWUay7QuGb16qWR
         53y5lv1DjF37+eLhGrYrElQ3+DDXWYMklBzJCS67L2sOkkCQF6b1BA3VZth4FTvJIs/d
         rXoJMx4A0gab9j4QJdAVmqL/QhJqIu+VZUFVR52x0u7i4pv8oYQH0FcImxbrfA/Ny9DG
         5YALQUBatZzrAhLmwJXTrPCb5Cp+/LksgBvDUoNjWBIOvp+RcQ7+itmsrGcVgRSOVoMd
         ysWCRevwVGAUSJpU1LsXPhJWLJMsJ5L52gvP58KKO3X1Lgts272CR5+obpohL/wjJj0k
         no0Q==
X-Forwarded-Encrypted: i=1; AJvYcCXlckoWlJUlgl2z/vz9km8HLOO77YgH+byclzG+XqqhK8A6syjTGGFtDN7T5RPFDOFkGBJC@lists.linux.dev
X-Gm-Message-State: AOJu0YwvZzONTKZZ8KpBfmelvJu8Gim9Vkmhxszg8PRzqptGpX0C1Q2D
	1JAuHO+rIELDO01wkRmW4O4mAVc3sp2ryp1bxmSlmIWcJidUpQPNvtZk+COQXZr+8oVNh0QjlDn
	AUWzGbDZGmnk39duRZUn9RRTHoQoCaws=
X-Gm-Gg: ASbGncvcYo+/sGu7fR5dNpTOO7t3+bC0N8iiORa4Y+viAb7CHmM+NxmOV8H2k3QpbSU
	0WzGpBJ9bmDYeMzm6pO0JZLM5Cxl8AcJ3Nv5zOMVVoixHZaKbXmh4pRPr3pzH4rsFu1RZwf51eH
	dR0Iq6K5H4urhtgYGHjXeRo5NtxecickqFWy46xvsGokdXuj1reNJjxC60LuFWYqH5dcxSywwD3
	iByrCgL
X-Google-Smtp-Source: AGHT+IE+z4+xt5cvZ+sXihIbp5iDRwg5tQkdFEtlsrZEuapErCdlSkVx46rbdIIvCbU8DY+6UACyfyOSk8YZvE56+Rg=
X-Received: by 2002:a05:6871:b1f:b0:2ff:9c45:4f51 with SMTP id
 586e51a60fabf-306c6f9537amr6140736fac.15.1753387379904; Thu, 24 Jul 2025
 13:02:59 -0700 (PDT)
Precedence: bulk
X-Mailing-List: criu@lists.linux.dev
List-Id: <criu.lists.linux.dev>
List-Subscribe: <mailto:criu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:criu+unsubscribe@lists.linux.dev>
MIME-Version: 1.0
From: Andrei Vagin <avagin@gmail.com>
Date: Thu, 24 Jul 2025 13:02:48 -0700
X-Gm-Features: Ac12FXyw8K1x7qoG1tqDHURxg0BFnQUWWS9fJjqqa70xX6WKuXP5HZvWasYYtZM
Message-ID: <CANaxB-xXgW1FEj6ydBT2=cudTbP=fX6x8S53zNkWcw1poL=L2A@mail.gmail.com>
Subject: Re: do_change_type(): refuse to operate on unmounted/not ours mounts
To: Al Viro <viro@zeniv.linux.org.uk>, Christian Brauner <brauner@kernel.org>
Cc: linux-fsdevel <linux-fsdevel@vger.kernel.org>, LKML <linux-kernel@vger.kernel.org>, 
	criu@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"

Hi Al and Christian,

The commit 12f147ddd6de ("do_change_type(): refuse to operate on
unmounted/not ours mounts") introduced an ABI backward compatibility
break. CRIU depends on the previous behavior, and users are now
reporting criu restore failures following the kernel update. This change
has been propagated to stable kernels. Is this check strictly required?
Would it be possible to check only if the current process has
CAP_SYS_ADMIN within the mount user namespace?

Thanks,
Andrei
