Received: from mail-lf1-f46.google.com (mail-lf1-f46.google.com [209.85.167.46])
	(using TLSv1.2 with cipher ECDHE-RSA-AES128-GCM-SHA256 (128/128 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95D928F49
	for <criu@lists.linux.dev>; Sat, 29 Mar 2025 18:19:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.client-ip=209.85.167.46
ARC-Seal:i=1; a=rsa-sha256; d=subspace.kernel.org; s=arc-20240116;
	t=1743272365; cv=none; b=K21TSVO3zsgllCLdBlXzlfxA8HAoDKMegF0ZkSJ4Y/R0BjHOlO++KSqUmf83ha6kyCQ7l+Ty3/iqsXwgnPGCT6Ig85zg9i5QLzpDE997OkS/1Y4j1RaiJRT8qAuN55ezDnOoHn6DPn/Qb3uiViTI8CqiV4C04e1TFB96rtjs1AA=
ARC-Message-Signature:i=1; a=rsa-sha256; d=subspace.kernel.org;
	s=arc-20240116; t=1743272365; c=relaxed/simple;
	bh=Ejh35y+xeQbYpmB49O/HbvIcVko579MZzayHhRxe9r0=;
	h=MIME-Version:From:Date:Message-ID:Subject:To:Content-Type; b=S948USHwBecXYvdwfFgecBfisibY7oH8WeCHhy2zoiv0ncJNRX8sR5UvK0JXHL62y/pwLqRbQPi918k3Nairq7k5wtirXnhBnxN9qdikJ620GsUGtG1E7RLPwvWXahU7e7FWRwptyYMsqHSt0SGJbr6y5+Pqa3ExPvjLvm/N8Sc=
ARC-Authentication-Results:i=1; smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com; spf=pass smtp.mailfrom=gmail.com; dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.b=QWhxQj66; arc=none smtp.client-ip=209.85.167.46
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.b="QWhxQj66"
Received: by mail-lf1-f46.google.com with SMTP id 2adb3069b0e04-5499c5d9691so3407930e87.2
        for <criu@lists.linux.dev>; Sat, 29 Mar 2025 11:19:23 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20230601; t=1743272361; x=1743877161; darn=lists.linux.dev;
        h=to:subject:message-id:date:from:mime-version:from:to:cc:subject
         :date:message-id:reply-to;
        bh=Ejh35y+xeQbYpmB49O/HbvIcVko579MZzayHhRxe9r0=;
        b=QWhxQj66p1hluTp0tkD1/5mwuaAbvu14x+MusMXvdvxF71DfjEc7ek6GVxK73r5mIi
         /4t/fzQcIJLoM+ugciWxBF84GdoiN0YTa9lLTt+yvbN8K1mCWGt0J3sc9GsCd+fiuBOR
         Fh0WPc1ynh2sddXAuyKfiVKJiKX1WIk1qKjnAgT4e9Q2ScFyuFrXVq6K4yyyloswJtZy
         iccgekyUONnxgyE6IuVhGQBr3Y24n0cuWSEAZezNt3Otcd6+N0lCCbVSQORXxoImqpQE
         zWB6+BVMNN8pgiJCACFHtuwxWY8JXaIpergO+mTdZ96+OnOo6G4z4WMji7yhCNvItyzh
         kk9g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20230601; t=1743272361; x=1743877161;
        h=to:subject:message-id:date:from:mime-version:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to;
        bh=Ejh35y+xeQbYpmB49O/HbvIcVko579MZzayHhRxe9r0=;
        b=ucxVTWhLP8mvC1wyh/mtksmaneUCVF3ypx5Q7Arib+whcg7sDw+EcLujyrmCYes0RA
         ZHdkATBn6QTIby/d7dLXRNDwx9ClLzEqmNQLZ1KhAPOQREmOWgFBKV0cWKBwXJWMY59f
         +PnARFmw1KdhH7wzKY8jBzm/JAp7KEtQrVya/bs1Dg9tJsxXsxT5P31bLhFkwQsoZd9i
         ZtGaYuZNNMUO8FbNbiUpwUSJ7h7wDSM0wanHQYPTdJ7wZnaYQPm5sxXriBdbm9LkKIZ1
         VTBhasGhvUUBuHVwR8IV2PWK+sM/Sw2YI/KoL41Q630bfT9ERBN8Kt3vjBoCO6UxT8yx
         gQhQ==
X-Gm-Message-State: AOJu0YweQI7OChvs4CT3ltxt+rPIEujO54rRvgEnDqzxeuM3kWQszX7L
	whbYoiJ7Y+Ne4Ks0m93TwnIfNX+MpLFB4r1dhZhAA7D+wVxysmUpwErk1fJo0V/pJYMKxK61MF6
	tPFTuR1VCFqf+RJvo3sJ10pm+/W+r/cXs
X-Gm-Gg: ASbGncuuXrbpg9FVIQI7t0H4Y1GDZTxSXuReBVimhQWAXDjwpXv0+rmjfe4Nvd7k0Rt
	+raUEfDV3ygiGxHoJVEsRFlh3l8BSwum6cgIUGvkhgN8QPUpm3bmC2oDF1oSeizWgAwmwFqCh02
	EFVNuIuq6eeJPiqZZKoG2NtpiidxqeET0N/PPl3FawC22a2XySYlBbsogryF5j
X-Google-Smtp-Source: AGHT+IGw08HEVHilGaPCFM702EhyQn2IiwXat32q8d0sHwYWJX4WWy7C1tui8MaZMrPh39GVbxxQ8yRFDtSSgdUSSEA=
X-Received: by 2002:a05:6512:3ca0:b0:54b:e70:3658 with SMTP id
 2adb3069b0e04-54b10d92ab1mr992653e87.2.1743272360687; Sat, 29 Mar 2025
 11:19:20 -0700 (PDT)
Precedence: bulk
X-Mailing-List: criu@lists.linux.dev
List-Id: <criu.lists.linux.dev>
List-Subscribe: <mailto:criu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:criu+unsubscribe@lists.linux.dev>
MIME-Version: 1.0
From: Andrei Vagin <avagin@gmail.com>
Date: Sat, 29 Mar 2025 11:19:08 -0700
X-Gm-Features: AQ5f1JptcE2vaFhMyS4nYNAdFv_hZdLWu4yHN9GrLcPsIZbSU1d-_3vTKuf_X3c
Message-ID: <CANaxB-x_O_KqFEYjypxbkLJJB0vUBC0qk5THfSxnDYpFiPJkcw@mail.gmail.com>
Subject: CRIU 4.1 "CRISCV" Released
To: criu@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"

CRIU 4.1 "CRISCV" is now available, with RISC-V architecture support,
PIDFD support, and ARM64 Pointer Authentication Code (PAC) support.
This release also includes CUDA enhancements, bug fixes, and general
improvements.

More information is available here: https://criu.org/Download/criu/4.1

Thanks to everyone involved!
