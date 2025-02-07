Received: from mail-lj1-f169.google.com (mail-lj1-f169.google.com [209.85.208.169])
	(using TLSv1.2 with cipher ECDHE-RSA-AES128-GCM-SHA256 (128/128 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA0077E9
	for <criu@lists.linux.dev>; Fri,  7 Feb 2025 02:37:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.client-ip=209.85.208.169
ARC-Seal:i=1; a=rsa-sha256; d=subspace.kernel.org; s=arc-20240116;
	t=1738895824; cv=none; b=agTae3Qjzs0zWA/GCMKJXhpYka9aU3t2x+JzzTP05jdN2ogh4NHA91KWONQPmv3J9pz86fL3kOhsJ870oEDcOonYIx8DRO3Uvv8zLgrJ/zhF2dk5/TrDTbDYHgWOz51Tv7cKXC38+/i7QXRTVCdWHNVtgsSXa5VD75Sm36SmqSg=
ARC-Message-Signature:i=1; a=rsa-sha256; d=subspace.kernel.org;
	s=arc-20240116; t=1738895824; c=relaxed/simple;
	bh=tENbXO5olVVT76uYJIOs32ddfWfIKZRZ5RnCGVOAY3o=;
	h=MIME-Version:From:Date:Message-ID:Subject:To:Content-Type; b=bv6IW2pHvimcMyoQ1O4MqtU5hrGAy1DcgIvluGxbWAxfNK8TSd8dqtSnkonkIY/Jwm2s6TMdXxX6EHekUQHJ6L/s/2lVG6+8YBZoNfsvYKa0dTr18EjQFhtBoG6mEboR+Srrcqh0sihRZFLqlZmEOXJA7eaar73njP+KhqMctKw=
ARC-Authentication-Results:i=1; smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com; spf=pass smtp.mailfrom=gmail.com; dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.b=glxC62Lx; arc=none smtp.client-ip=209.85.208.169
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.b="glxC62Lx"
Received: by mail-lj1-f169.google.com with SMTP id 38308e7fff4ca-30229d5b229so14483221fa.0
        for <criu@lists.linux.dev>; Thu, 06 Feb 2025 18:37:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20230601; t=1738895820; x=1739500620; darn=lists.linux.dev;
        h=to:subject:message-id:date:from:mime-version:from:to:cc:subject
         :date:message-id:reply-to;
        bh=tENbXO5olVVT76uYJIOs32ddfWfIKZRZ5RnCGVOAY3o=;
        b=glxC62LxiaMaK9G8PtyRF/5ZxwBs2VJfHtuGHYbMvOS2+vAN/Up7LPAPwDv1PJJbmK
         j3PuxkvmpzKFNZQuL79snphaEIG/QzhyBW2S5HI+FcsLDvr63vHDnXFIaBf86UD9imK2
         +6cEnEiNYvHuw2gG1Vpo9NSMUyYSOUtpSKp/6vT2FvKA+jBknJ37sQ/qE09XXIMpZjqe
         OeV+go60mkHQHtCtUJAbPgNUcFJK80qr+6jh7rQk26DsIxdQ3W1jje0G2X009CGeHXWd
         Zv6SuZnlUpnQBkojLpYftOQU/6NxS6GxWIsXDYFPKLqpyRW0MYBmfwqkNYwjYIK3KcnK
         djkQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20230601; t=1738895820; x=1739500620;
        h=to:subject:message-id:date:from:mime-version:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to;
        bh=tENbXO5olVVT76uYJIOs32ddfWfIKZRZ5RnCGVOAY3o=;
        b=OrclCBG5OCA241f1BUE1lTajzvVd0BZs9PAV4D2gLWDd9Wx1PdHDZxPRg6k7nYXmwv
         VvZTVxj04WeSk6ySuu/8zanj3dXpW/Mf4BKmFrs18hYJob0aCyHVVqpBrmWRGcjaE+PA
         1bd5Ya45mKv597Ix1i/mzJPBOaaAhB39REKMlJ6K4Qjxv6NbiAyn42d5E4yrewSk8NS6
         58t5tJagOittTgogly15JB753RWT1lhVbx2DKC+PyCMH5v38Y2YzAixgiQ7jqye87qrL
         FvAVoKcXebRjt3jaF2Ih648qJdQ7BivtGnrYAoHBBsX9Z6UF0xZy7zY1vKWs0XSLheg3
         ErWQ==
X-Gm-Message-State: AOJu0YzkUxgExm0/Q87C0Ug2Al0QSkJJhs4JNSkrWlcpiiIEtsQAtbAL
	bhZ+ipaAobtnM6YoT7v3S92T0n6ifpBUoQWgn9KbEISksNmYDrXfnfdgvoMCEztDX/nKoQbbHEX
	kzsURQ9WtxOMGUEH6PR4oNIAQZK65CmfZ
X-Gm-Gg: ASbGncsRb7SvR7eJDCy1xok8jNZzRQdauxurwaqvX8iYBagxlElDgN8V1J9o0XO9j4e
	OlRRJP2HNkGVJHeahxVpFYIie8cARr//STCOLDKDv4a4iX4vjMUtjQBApltvRwU/W1FDdjFE+7w
	==
X-Google-Smtp-Source: AGHT+IEH2cAqy+xKKgBs6eqi9oOzt8PSAW8EM38RHkBb7i8839K/usoeN/fbDhYDvW0uCQp7YT9arVBHodDIeiqaj4g=
X-Received: by 2002:a2e:bc23:0:b0:304:4e03:f9c7 with SMTP id
 38308e7fff4ca-307e5a746a0mr2812531fa.31.1738895820013; Thu, 06 Feb 2025
 18:37:00 -0800 (PST)
Precedence: bulk
X-Mailing-List: criu@lists.linux.dev
List-Id: <criu.lists.linux.dev>
List-Subscribe: <mailto:criu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:criu+unsubscribe@lists.linux.dev>
MIME-Version: 1.0
From: Andrei Vagin <avagin@gmail.com>
Date: Thu, 6 Feb 2025 18:36:48 -0800
X-Gm-Features: AWEUYZmBi5_ae-VL2UpUkouEJNliuZqo6mliEb-Ta2Qt41WF8hNpTHvSya2RhP0
Message-ID: <CANaxB-xk0f9y5+jxvOgkPKSjGtu=ipUUMw30_aaD3WTdjBiTxw@mail.gmail.com>
Subject: The new CRIU mailing list
To: criu@lists.linux.dev, crml <criu@openvz.org>
Content-Type: text/plain; charset="UTF-8"

Hi everyone,

As many of you know, our previous list had some technical difficulties
and was unfortunately unavailable for the past few months. We made a
decision to create a new one. Hopefully, it will be more reliable.

You can subscribe to the new list at
https://subspace.kernel.org/lists.linux.dev.html.

Thanks,
Andrei
