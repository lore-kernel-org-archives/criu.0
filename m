Received: from mail-pl1-f172.google.com (mail-pl1-f172.google.com [209.85.214.172])
	(using TLSv1.2 with cipher ECDHE-RSA-AES128-GCM-SHA256 (128/128 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 942D637881D
	for <criu@lists.linux.dev>; Fri, 21 Aug 2026 17:33:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; arc=pass smtp.client-ip=209.85.214.172
ARC-Seal:i=2; a=rsa-sha256; d=subspace.kernel.org; s=arc-20240116;
	t=1787333593; cv=pass; b=PqpBbVi+WQwEcOZD6cvIto9D3Wl2keaoIJLaXZoLUV6YcV/6iVh3g+hu1K+SOZZ/NzhomSE2Mxam1Qjn2XO4Qu6aZiKh4Z6SLKyd+4WOna80Lkono5Zu1f+Yb4l4bXBZjwPPq7Z7gNktFN6WRAjCfaqta3ryDsnzM082M8rXoaM=
ARC-Message-Signature:i=2; a=rsa-sha256; d=subspace.kernel.org;
	s=arc-20240116; t=1787333593; c=relaxed/simple;
	bh=hJ1XYvm0WwD1lo1NMCJ6/ECnrCbYVM6KG9HN09Rbv7A=;
	h=MIME-Version:From:Date:Message-ID:Subject:To:Content-Type; b=Oy2z7FmzQKG6NXEkOVN+GltEAzjuRg0aIMM5ay/DR9mhTxXPrwk9DYTuWDn/gLDi/2yhSdPGJn4+0W8rXqOKAI0DzH9WMP0KXJdWQMSfO72F6V51VvhcyXRBK7Gn5C5nONCpxfuucWuhn8NHLhlDEaPgdCKgm+d42/VVC5zGb5s=
ARC-Authentication-Results:i=2; smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com; spf=pass smtp.mailfrom=gmail.com; dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.b=llVG50bF; arc=pass smtp.client-ip=209.85.214.172
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.b="llVG50bF"
Received: by mail-pl1-f172.google.com with SMTP id d9443c01a7336-2ccf2360620so11179245ad.3
        for <criu@lists.linux.dev>; Fri, 21 Aug 2026 10:33:12 -0700 (PDT)
ARC-Seal: i=1; a=rsa-sha256; t=1787333591; cv=none;
        d=google.com; s=arc-20260327;
        b=sciD6G6znFbGbcCfTl+3DQ/+KwyF9mEfPYOiiIctVVn3m+gNnhmH0a74xPYYaD8j1J
         N2wKTzBW9lYZDUQpdJ2vhG9My2jhlN4acQ10E19ylp/O1RjK0f+4VZnIcV5BRpsKWx5k
         Jzt3FBSJ9pPhojhbDQPKd8pRztrCqO5dzRp6H+ibuB3Z8rpHWmUTp2/EEcUrU5hy+iZM
         9O8GFKx8fTiluZkW7yRI+hEtH1g7fs5t2BMvi/PHrSOC2cOC4o79RtIoaJeuzYPgoXOl
         X8fnwBS+MeFvKSfhNzCr8kUbUmOLxiiVlDoD7IacT2S3vBCn02iP/5X20GYXrzGrBtEO
         VR3w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=hJ1XYvm0WwD1lo1NMCJ6/ECnrCbYVM6KG9HN09Rbv7A=;
        fh=7ikekvsLWv0ypxjxODngFW0noBKPHONXSym+5upCKss=;
        b=GPKLQWSoRIfkY1H0BJIGzvCABhfDuT8T0sqnGzFHn+0vPtCNKy+xpJBysr/gTL5+20
         WSs/wFZ0LWQJWtXzXMpT6enX3BXa40+/Yh5SxyGv9HwQwT4a75SBzKR/8//rJAAgEVSi
         CfbTtSDz/glEPj/NycIOrkxMQzT70wr1We8exvbzqxaESDYbdLJt0WfKBr3uUL2DhGvh
         +hR+VKLrOuBe2BSJGYctXX8HFUX0ePHQcf6fYNQunIU3D3PVLrh3Wfln6orRPJ4PPph8
         5r03wumbAkmHIhipXwGFCaYb6PjtaMDY9hMOFOhGcF8dG5UnbuSU016MXhSa7PlOIbLN
         twUA==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20251104; t=1787333591; x=1787938391; darn=lists.linux.dev;
        h=content-type:to:subject:message-id:date:from:mime-version:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=hJ1XYvm0WwD1lo1NMCJ6/ECnrCbYVM6KG9HN09Rbv7A=;
        b=llVG50bF6TAhrB3Cf3MmxOHZ+KTp1i1avWNmgR2faL8cJsBzhUvpChqFN+h33vAsr6
         lZSXWX0CC7Oa5JwgDxSRx+Vaj5ZNx7r+m/xM8QaSUBvRyWn8Cb8faDkaelWy/cw6UPcQ
         KWNd9/0xuvBYZmlylfC+qjQJalP0O07dqYuQ/naNoclR+zJEVt2YCTUmRtQVApVP5SXo
         lnGTZFyoqfYVanpMSYiFW/y4tK+ZvoCGScDg1cIduXOs/OyzxgKUgGfUvGOHniuL+sxV
         mP/M7ewJly7CxbNDGaCPGgHsIg5aQbR0pIas6+PYVU20RxPAsZ28gnRF2QXNEYLkMgfH
         M0DA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20251104; t=1787333591; x=1787938391;
        h=content-type:to:subject:message-id:date:from:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hJ1XYvm0WwD1lo1NMCJ6/ECnrCbYVM6KG9HN09Rbv7A=;
        b=Xl2ZzsgkKoioOt6Px0OaL7a8jidwQHnTpgUkzDVE71VjhTccun3Q2cHhCTTdbyD4r7
         7DnMuAzdFuN6CmuphQDiVrXprRbwcr9dI+100mPzmvHAnUsaG0MVTadOjANFgyy1Se4z
         8cpwl3CNy7CeQHEHKURzieiW6hf4YBFJFw2b9+B1PynEha7PsrqMzCR4qcLWL1Dd992Y
         DK2Ao8oZ8W6136NkqSTmmiXc8L8fX40j/b567aVaSCiX9hMzhB1cW0csAAJG3rs8sSp/
         6SwQteJsuFzV/DYTbi0TlOUZjQaIjr+A2qSETiad3x/RawrO0gaBtmYZ8p7SaSZfcOxG
         hd1Q==
X-Gm-Message-State: AFuF++mfC9ITlm92JBLEhkLvnh7Norc0/R8Awkf2R3DxqbfeoItSdY7b
	oFEzka4n6oxQ3Rguw8Q8pfTu7hFRfCQAXOEDmabo6tyuNvOEHeEYMQY+wi6Uqz3HWitbMdCqRlL
	RPw2JtB4hxC+Z6PEXZsCxM+vERpSTNIsv5SlpRqI=
X-Gm-Gg: AR+sD12mIHstFaGWmZVOsHjljzpd5xaXElXxVDEUJCllqSgZxYjqr4H+E2ULOzOvUaz
	aS69FIVWEqc7EQG2C13gDYzllHGoqvn4IP3RNKKljBbayEonB3H3NG9EFqncZOPeSan2TvlAwQl
	q7pda4OSNjkUt8EON6xqLwW56HtF33EDpzN3MyxVSo1XOUiOkOP4N/KPiVxHzcAp80f08g+gq5M
	oNlqAiLIUk2+QSisRm80tTuNkw/lUFMOcRDFqVsvLQ1ZA7BMZgMywWzt6a2PaSH7pMW5xYP/tgh
	ceL3DrgdxnspjQlmV1eb6nxbjkByY+emVBFobC15yy9ZoQ==
X-Received: by 2002:a17:902:e943:b0:2d2:da8e:9017 with SMTP id
 d9443c01a7336-2d64af5096bmr158323345ad.8.1787333591520; Fri, 21 Aug 2026
 10:33:11 -0700 (PDT)
Precedence: bulk
X-Mailing-List: criu@lists.linux.dev
List-Id: <criu.lists.linux.dev>
List-Subscribe: <mailto:criu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:criu+unsubscribe@lists.linux.dev>
MIME-Version: 1.0
From: Rohan Pattanayak <rohanpxquantum@gmail.com>
Date: Fri, 21 Aug 2026 23:02:56 +0530
X-Gm-Features: AcwNN1VtPh5-zYVRMZ12ip-_mhRUjRHHotj2tTqoq_RJYdA2L3YGbU8-bIpHF0c
Message-ID: <CAJCj=fe4-KW=KvfCzpyD2v1GMSRjkyF=pnSxQHViY_1vE388Xw@mail.gmail.com>
Subject: Regarding New Contributor onboarding
To: criu@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"

Heloo all,

I'm Rohan, a CS undergrad looking into working with CRIU development .
Been reading through the restore path this week, starting from
#3019/#3018 and now looking at #3020 (VMA iterators).

I left a comment on #3020 about the duplicated list-walk logic in
restorer_get_vma_hint() and a second instance of the same pattern in
prepare_cow_vmas_for() in mem.c, wanted to introduce myself here too
since I think this is where the team shows up for daily headsup.

please do let me know on where to start contributing usefully.
;)

PS : been mailing using the app so got bounced a few times....
