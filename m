Received: from mail-oi1-f172.google.com (mail-oi1-f172.google.com [209.85.167.172])
	(using TLSv1.2 with cipher ECDHE-RSA-AES128-GCM-SHA256 (128/128 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F6D914A8E
	for <criu@lists.linux.dev>; Tue, 14 Apr 2026 00:11:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; arc=pass smtp.client-ip=209.85.167.172
ARC-Seal:i=2; a=rsa-sha256; d=subspace.kernel.org; s=arc-20240116;
	t=1776125476; cv=pass; b=o95WlK3Ey1MqVxgmSnDLvmFpHJDfnlD+mZSPrX0hO2u2P+mUqDqrtJEpGOfn8Hq9FUnJlPGYu4BdJQwICVgYRpVaZ2rzYiMOMaoCQ4aLQqkspr2lUme/n107cJSkfcsZBfaSrbosZ26Ww/Btd7jTMKbrWkopblveO9EWh3/vZhU=
ARC-Message-Signature:i=2; a=rsa-sha256; d=subspace.kernel.org;
	s=arc-20240116; t=1776125476; c=relaxed/simple;
	bh=0m12/jNp4Zogrz6hJFKiEq6UivgGVQAD/LA4+S0soWk=;
	h=MIME-Version:References:In-Reply-To:From:Date:Message-ID:Subject:
	 To:Cc:Content-Type; b=BSX1+Q8lAPOWN27nWGo+1mCBbHgAKzoQ7lp0+YTmu3zTUiyePoe5ZBen8TQcTTI8PeaeCBcwABwfW1GyYIihHbMaMsHtcpPqnCyFn57i7Yx2IN/V+N7MqiWI31C2YbMFMmjAPOGG3EpQ/Jmd9ca3FBsUpK1uyvDVMOsWe8x4ol0=
ARC-Authentication-Results:i=2; smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com; spf=pass smtp.mailfrom=gmail.com; dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.b=kRL6UlDe; arc=pass smtp.client-ip=209.85.167.172
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.b="kRL6UlDe"
Received: by mail-oi1-f172.google.com with SMTP id 5614622812f47-4704fb0d5b8so3190406b6e.0
        for <criu@lists.linux.dev>; Mon, 13 Apr 2026 17:11:15 -0700 (PDT)
ARC-Seal: i=1; a=rsa-sha256; t=1776125474; cv=none;
        d=google.com; s=arc-20240605;
        b=E8s1rRuCz6A8i5+v/M8SeOS/yJ1TYelDDlOyQ0OBu1KxZWRnRuArQJb4BpPVd+NGhq
         /i7YnKvCn2thRlIc+WIq9OnwrZ+gj36QgbmV8Agiih9KWe8Xk2UQ+VuPJmlsQldVpvYV
         jkD5CNzWznpUvqEv8MoZ6bEm6yc1ctH837dq2vcxQ55MosyzodWHoLxfAqr6Hl3EhY5H
         3fTrgqfwVURuSRzwQUjPph+y+8j6YE2stHyx9FE10xTMSyIr9b5u9Cci5SsMzaXOWor1
         8nhJMAKRAvDtwmUzZADSU62JbU2zm6LAWvGxfXHvq3V2SbGVB4h542/f2z4loWEHnKWa
         SQhA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20240605;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=0m12/jNp4Zogrz6hJFKiEq6UivgGVQAD/LA4+S0soWk=;
        fh=ItkkJxzTxw4ghwxLZfxBqIHE6D4aQ7/CTKocBdD9+Iw=;
        b=AZ9tCIOaBQCF1pIRP7ht5kEPuGw9ilfFmzQOJtciSf6TzRfWexfAXgtdJeSD62mUXV
         kV9l3gGu27JpkPrtZekntzztuHiNlxywfx9gOwOyZ5zELuKESNUqKYTwQd+e8vnifEiz
         3cohhiwiATM5SBiAilZWkNxq0o7uCZt8ipC4icnTO5tI8tmOOau1WpC97iUcexZ0NtwY
         E4B8146g38eFjefWEucXJ0JQcSJskITzRNqF0zKbI/7JoevNjvpk8rQswoQerXz9+fO2
         XRVUkqJQZl+QE3DTbl6IneODB/RWMOK242Kgpd9UH1zMen/JeABvjUi7OMQ4BbACxPmd
         mwFg==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20251104; t=1776125474; x=1776730274; darn=lists.linux.dev;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:from:to:cc:subject:date
         :message-id:reply-to;
        bh=0m12/jNp4Zogrz6hJFKiEq6UivgGVQAD/LA4+S0soWk=;
        b=kRL6UlDeqIp0qUZPN0led3B/8w3+DGEVs6tdTKPmmRRctZxE+t82xSczXRXdXcDDD7
         ZOCoCZOFiI7yqgwxl3h+n1qFy6x0LVDG9zJx7fwWiXVereiw/iF70DlBi8onjDKU6R+1
         uu3IL5slJ6tVoZh+yIf6eqyJu9lygw4LIEhvZftFBH24caW764O8FqHGIMz/ujThfUvf
         Ywo2q2ZJqPJ/qEk8WSzDvRbZRSanF2TtTUP5FeASP9/DuaCC1CzGWVgDPM0DldAkwE40
         OePJT2ovo00eKNUvS57auGhxfvodGfWgUftP63mbFPfecyqb/Vwz2ZlFV5G85Z+mPIDl
         nX6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20251104; t=1776125474; x=1776730274;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to;
        bh=0m12/jNp4Zogrz6hJFKiEq6UivgGVQAD/LA4+S0soWk=;
        b=KW7F2F3tXEw0zh6KUaQCmCj0GhCTsZ/REAncJSobNm5mgerPCxFBP2U2JGV3Wadexq
         8odMgT6PziXhb3mui7p9J/3m0KqW1NLVtTN45CfR2lulVAm8dpLDjIL+NzucHOENwMs1
         r4tqlsx92b3Hzh1zW4/AmUc69ifFasQlHpO4D9Zfq1DTR/rZfoIfRFwIhUuaH1QA1Vhv
         pg4cODU3i4fXJZ7iwOxea+IQOI1tGObirEFknCyUPpHzHbsLtdrkMrou5JZWtrCE+d3x
         xCHD0AUM4oc7isI3kSm4b3059PkCgTpNkuNb4LaArF3OYjj/7MsBS7jwCNwx9WsiNkfc
         tt6A==
X-Gm-Message-State: AOJu0YxftK+GfH4fWZ0ufj/4K/K+1AmOjpVcym1hJpxqMlmnKmHr+ACr
	YxnoGLBNUJN3V1jySoy6ettSRpsqqs3ZiJV1/o8VXxNi1tjK8RbpMgoFfeGJgdho4Y4JYxPrPEp
	e0p+cBjewwOG661x9q2al3lOGZ/SEonE=
X-Gm-Gg: AeBDiev+0hTuDegH03ZW9GEolZm8rtpB/au0S7fJ9VBu7rGDOTv8kCbkW4IeIeUI72k
	0syCQoElhGllz4MKE9scXX5JXkIkCL3CqIGPuBztAzm0Mbix9WXHV7JyVshwFKisTTvs7+PRGZG
	zAD4c1DO25pc5AE8WngRmkY68EJA/n33IU/NyqQvtxU+lnK8ZAGaWdk66RovJ7wK9Q0P81DzXNo
	UAF+cBtxnshD5Up/Ri9jZZK1brP8OVflTb6Ym2hFVlPV2e4hc2YRomMhl7Kq2hhnhMlb8tNWJDG
	vgAuLJSGV7GQaO0MGA==
X-Received: by 2002:a05:6808:238c:b0:45a:6adf:4d44 with SMTP id
 5614622812f47-4772ac6d2ebmr8834011b6e.12.1776125474565; Mon, 13 Apr 2026
 17:11:14 -0700 (PDT)
Precedence: bulk
X-Mailing-List: criu@lists.linux.dev
List-Id: <criu.lists.linux.dev>
List-Subscribe: <mailto:criu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:criu+unsubscribe@lists.linux.dev>
MIME-Version: 1.0
References: <20260408095219.26350-1-academic1mathura@gmail.com>
 <CANaxB-yLxYS43+uJ8Ag7+O9mieqoq6UHd+sXaSOTSDbJ3efCTA@mail.gmail.com>
 <CA+QNo220nhDmyazh=JQi0OEfhsGAc7az+GRkM=G5KdZj4+SyNg@mail.gmail.com> <CA+QNo21xqr2+8uHe6FXPgo0213unvDEDFS3Yp5kZw0uU-ZLObQ@mail.gmail.com>
In-Reply-To: <CA+QNo21xqr2+8uHe6FXPgo0213unvDEDFS3Yp5kZw0uU-ZLObQ@mail.gmail.com>
From: Andrei Vagin <avagin@gmail.com>
Date: Mon, 13 Apr 2026 17:11:03 -0700
X-Gm-Features: AQROBzCeX6D2iOSqQFTYFRL2wWJaJeF4UzxBrDD5AJp4kDt6zVc8Sbk3PetiiWk
Message-ID: <CANaxB-wMBRb9-kJ7kpUiONQuOo+T-pgLCub1m_N_mcqGR_o0Ng@mail.gmail.com>
Subject: Re: [PATCH v3 0/5] Add new system call for non-destructive peek and
 inspection to posix ipc mqueue
To: Mathura <academic1mathura@gmail.com>
Cc: criu@lists.linux.dev, Pavel Tikhomirov <ptikhomirov@virtuozzo.com>, 
	rstoyanov@fedoraproject.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Apr 13, 2026 at 4:30=E2=80=AFPM Mathura <academic1mathura@gmail.com=
> wrote:
>
> Hi, Andrei
>
> Thanks for reviewing and time,
> I saw the code what you pointing to, here is current constraint what I se=
e-

That was my mistake. It happens when I am rushing through some
unfamiliar code. I wasn't aware that IPC queues and POSIX mqueues
shared some kernel logic. However, I still think it=E2=80=99s worth looking=
 at the
MSG_COPY implementation for IPC queues as a reference.

Thanks,
Andrei
