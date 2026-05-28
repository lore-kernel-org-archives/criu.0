Received: from mail-ot1-f42.google.com (mail-ot1-f42.google.com [209.85.210.42])
	(using TLSv1.2 with cipher ECDHE-RSA-AES128-GCM-SHA256 (128/128 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21F9F3F9F35
	for <criu@lists.linux.dev>; Thu, 28 May 2026 17:08:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; arc=pass smtp.client-ip=209.85.210.42
ARC-Seal:i=2; a=rsa-sha256; d=subspace.kernel.org; s=arc-20240116;
	t=1779988115; cv=pass; b=cpN55etl3XSr51tFI5JHQXevLQFSuiU54epxI4dtyuGE5PVdpVXQp1EKpsDI3r2BLVdZbBHW8xih98GverHzUsO6kBqwNYG4UN9Negna80bgg+sPV6goCTp8Nopy5+G0la9o+tHuyiBeeXq1p6/Ssy4oEauoIyS9HtMpPfbmbDo=
ARC-Message-Signature:i=2; a=rsa-sha256; d=subspace.kernel.org;
	s=arc-20240116; t=1779988115; c=relaxed/simple;
	bh=9jYSkpT4vtDChH8neYQk33R6QDLXNggrYivoWfmSVeo=;
	h=MIME-Version:References:In-Reply-To:From:Date:Message-ID:Subject:
	 To:Cc:Content-Type; b=ncp8KRLTBSymsSlIrt5qoan+sUXiFpmJKN0w3oX2M3zaU1BYhlkVDMYPIaVJPmpKgmULX5fYesJT3q19TGmz1UvI/jL8tLPPmzCAHUKJrx0miufQCct88Ar5RmnzLJQ2GpDUmUWxrgZHAxo2byD5tiaLO69b+Az886QByLDPBkc=
ARC-Authentication-Results:i=2; smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com; spf=pass smtp.mailfrom=gmail.com; dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.b=Gnx0LFpo; arc=pass smtp.client-ip=209.85.210.42
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.b="Gnx0LFpo"
Received: by mail-ot1-f42.google.com with SMTP id 46e09a7af769-7e61b59e03eso4272159a34.2
        for <criu@lists.linux.dev>; Thu, 28 May 2026 10:08:33 -0700 (PDT)
ARC-Seal: i=1; a=rsa-sha256; t=1779988113; cv=none;
        d=google.com; s=arc-20240605;
        b=KhmpVwZ8LLe/c3k9c1VTzjtmBs06jL2/Y5cNm8u9cd1USHEMg3J0qvdQL4mRarzRxw
         +fhe0qjBiEFxeG8bHIYbMsbxZt61RLPf72Nq8KKHytjc0ue/lLku8HduI1oOQCeMbY6M
         OMBRFPdcfNNzyadvIjlETssvD/BgbmLaY64n8Wrf/X1LikcAlyDN32O/sv1QCA0GKd3D
         Uoakr6z5NwTuaZRkJLisax6xO3ImTc3qK/oGScGSm17jh8mVHAi+8WcT3DfdOP5cWhVO
         jE2KUEgsqV4u0nNuOLTyoO3RhxPyxylrihLabrsyvbHe9/eFS5pMXrROVJIqVXtxjxhM
         +5VQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20240605;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=9jYSkpT4vtDChH8neYQk33R6QDLXNggrYivoWfmSVeo=;
        fh=5SVhif1VJ955H5kplch8pyxzIOfgxAOb3A3JUcPd74U=;
        b=fKGUkUTnttySnxCD9cCzbRWpJtmcLjA/Y/2g+EXdm8A4WJPeH9a05/OnFbqSfv3Vwy
         elOphkWcmKjzTx0WswoJRqyttWT4F28zvssgTDYTLpzoteZDGuVNgNeJBBGvrL+ntpvm
         /JByfXIfFRpPm8XphzEKr1uBCsngph7EUjWfquVF9boij7o94d6H7y4ZnhShzuu+Yjdf
         EpM+Cr7iUqlTjubTeF22dVuprQgXtBsMFAg6g/x2t31ETcUZvL73R6Sys6cxGEjTUulF
         oe1Tk3tg4NCSwpF2DY45SMPaJmObROEmJcTnU4thBRs818B35cUxHY9EaoY1QntFsQNB
         YOLQ==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20251104; t=1779988113; x=1780592913; darn=lists.linux.dev;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:from:to:cc:subject:date
         :message-id:reply-to;
        bh=9jYSkpT4vtDChH8neYQk33R6QDLXNggrYivoWfmSVeo=;
        b=Gnx0LFpocj0GJH63gxFAjqkftkX8N9bxu0Rb8fxF9sYjnNUVeojo2SxkdfrIsLCak5
         dFhVRi9c0ZWqyNHE4Af4jx72hDMQK4EzUgWxZom4SSlRj7fUyo48OZYj4BAyvVwIFryn
         ZmzKDQa1guhlTF+n5Y8FKm43hz0tXdynpffz/kB9CySYostgVBoP2mBPI9KMExNdefD8
         2sxUG5cIXFL7wyG2hfUlqCvFMvyAPwjUQIGdl5jWCFXXyOXMEqqPuTNmT9Ml8MUdmCrN
         expJNYEBL3BPMoJOLyPYYJw7xwffVX6iE57VPbvAcr+0iQtaJn+IwDKAy9xR7FKXdelw
         U6Xg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20251104; t=1779988113; x=1780592913;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to;
        bh=9jYSkpT4vtDChH8neYQk33R6QDLXNggrYivoWfmSVeo=;
        b=Cu9uIbVyBr24EP9cSwV1AfDinoUJRRV7pnGb8OSITT1kAONF/nTqLE6qIZ8sI1mwRZ
         9yQd9QRpauFSQnsXzQqZ2bZxUHvhH/IW1vNC/S6t6eMg/hbPZB+U4i1y9bcty3Uai4ET
         xXCQfrz/ZhWK6sZX0YnEoqWokVpkhBJpVhIZ6OsRRUP4jMA9zS4mh0V6lIOJAyCX1PIp
         UOWDZotkDwC3UehJgzbDKncUUnUfb3ylYR4uc9r+tsTsGc6b1aWkTBU2BhtnP21/GI4k
         z6PYCzJxMhMaLs9MeClfeG1v5G9jD242L4mBqpM5W0juExemt1u/GOuDqSiUKincfZ29
         XKZg==
X-Forwarded-Encrypted: i=1; AFNElJ8jcgWvuK7als4hBsiaIoRdf+6uPyYYyAZaFPMdz8czMrsicSSarFHP9sjshybS+hKAKs3m@lists.linux.dev
X-Gm-Message-State: AOJu0YzpZU96nyncQe0VGRfmfaP9zZqX0/Z3X7AQoSPr5DBxs4IiJqVo
	ZFfo49HqGRLbc2tHusyZ1Q1gS9H6SbkzPlYVX4c9qiHQ7267fbYN1PKl1fxPYcRA5m//q6TAG7j
	VD2uOFJOyBgMsiyJ/XmcK9SlG+xQEAJE=
X-Gm-Gg: Acq92OHcOTCUoT2s3/+UVa7rcU7CHDmKMhLzBohGqMFs8ouZWS3lKKEGq0J4/E8bIjl
	6nud/nh1aKI8Xvsm+uyzKJJTurSerIzrfpVAfpRoiKQd+Lk3ukRZUnrTKt4fLEfK9NSgUtnuEzZ
	x89uhgMcIEnBmJqFSYceexO0l2stFFRaApAC4Pc4xRt0YkrjoKoH2wSNFqUzvDHZpdW/ARhRn6k
	o2gRIG2AZl0oIjrgzucCG1aGPzgoUaEPYyOVT9asWx5MLycWjizH7vMsYKv3L2YoKQEo5PbP2GE
	dP5y+LO5f038gQuC
X-Received: by 2002:a05:6830:6010:b0:7de:42d5:6243 with SMTP id
 46e09a7af769-7e5fee220c4mr18023798a34.13.1779988113110; Thu, 28 May 2026
 10:08:33 -0700 (PDT)
Precedence: bulk
X-Mailing-List: criu@lists.linux.dev
List-Id: <criu.lists.linux.dev>
List-Subscribe: <mailto:criu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:criu+unsubscribe@lists.linux.dev>
MIME-Version: 1.0
References: <20260526205047.3339490-1-avagin@google.com> <20260526205047.3339490-2-avagin@google.com>
 <20260527-agent5-item004-x86fpu@kernel.org>
In-Reply-To: <20260527-agent5-item004-x86fpu@kernel.org>
From: Andrei Vagin <avagin@gmail.com>
Date: Thu, 28 May 2026 10:08:20 -0700
X-Gm-Features: AVHnY4IcAr08XcPThF1N4XTDwEnIvqzu0MaBmXN3xhIDxvG2XR_d6U3LaI-_8x4
Message-ID: <CANaxB-wH7bot4GgAnCcGhVbM3xuvC6eyyQtre2hDudwOpfTH5w@mail.gmail.com>
Subject: Re: [PATCH 1/5] Revert "x86/fpu: Refine and simplify the magic number
 check during signal return"
To: Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>
Cc: linux-kernel@vger.kernel.org, criu@lists.linux.dev, 
	Sasha Levin <sashal@kernel.org>, Borislav Petkov <bp@alien8.de>, 
	Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org, 
	Andrei Vagin <avagin@google.com>, "H. Peter Anvin" <hpa@zytor.com>, 
	"Chang S. Bae" <chang.seok.bae@intel.com>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, May 27, 2026 at 12:49=E2=80=AFPM Sasha Levin <sashal@kernel.org> wr=
ote:
>
> > This reverts commit dc8aa31a7ac2 ("x86/fpu: Refine and simplify the
> > magic number check during signal return").
> >
> > The reverted commit broke applications that construct signal frames in
> > userspace (such as CRIU and gVisor) if the frame's xstate size is
> > smaller than the kernel's fpstate->user_size.
>
> Holding this off on the stable side until the revert (and the rest of
> the series) lands in mainline. Once it's upstream, please ping with the
> mainline SHAs and the list of trees you want it on, and I'll queue it.

Will do. Thanks.

Thomas and Ingo, this revert is critical for CRIU. We've received
reports of silent memory corruption caused by the original change. Could
we please get this merged with high priority? This patch has been
pending on the mailing list for a month now; it is identical to the one
sent here:
https://lore.kernel.org/all/20260429000623.3356606-1-avagin@google.com/

Thanks,
Andrei
