Received: from mail-oo2-f39.google.com (mail-oo2-f39.google.com [74.125.231.167])
	(using TLSv1.2 with cipher ECDHE-RSA-AES128-GCM-SHA256 (128/128 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62E643B6354
	for <criu@lists.linux.dev>; Thu, 24 Sep 2026 21:50:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; arc=pass smtp.client-ip=74.125.231.167
ARC-Seal:i=2; a=rsa-sha256; d=subspace.kernel.org; s=arc-20240116;
	t=1790286631; cv=pass; b=H9As+SV1mGh2+rgZrAg4k9Jb+3Hp1EbfD8EENYEemEAYKNHyA9oPByEQvQmXUmGhoyblVoHDavMXykDNQ31CNkT6JhImGaUBPxKp9MEit29phAYJARH0PDRG+pu5SqVqc01iQqwG8SqNoo9wb4y2f3fwpSVNERXRVvbSWfNKW4U=
ARC-Message-Signature:i=2; a=rsa-sha256; d=subspace.kernel.org;
	s=arc-20240116; t=1790286631; c=relaxed/simple;
	bh=clHezw7lNcTBnAgv3tP/vBGWmKfAk8upqO3gMWmQtoU=;
	h=MIME-Version:References:In-Reply-To:From:Date:Message-ID:Subject:
	 To:Cc:Content-Type; b=Opbg3RskReQUL7I2uwrlf5MfqDHKAyvc8stm/7jQOdj5TRFMVPW0DaOG5cyapuNlmfn+FyIZd8DQA2Z84NmLYG8Qd4Q7G5XlpQk8CZI/iKk9PviyRbOugFf2T2YjYa9QekclTdWy4829YfC5rKFDHAOY4Or9+DPWoDPGA+EZJ/s=
ARC-Authentication-Results:i=2; smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com; spf=pass smtp.mailfrom=gmail.com; dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.b=G6PpDXuX; arc=pass smtp.client-ip=74.125.231.167
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.b="G6PpDXuX"
Received: by mail-oo2-f39.google.com with SMTP id 46e09a7af769-7f4f0d298caso157564a34.0
        for <criu@lists.linux.dev>; Thu, 24 Sep 2026 14:50:30 -0700 (PDT)
ARC-Seal: i=1; a=rsa-sha256; t=1790286629; cv=none;
        d=google.com; s=arc-20260327;
        b=IZKsWv6etBYRTDIa27scOJOJXl52a3vAYCrpbaVxriN8Vg6l+SPotvcixRIKw2tfZk
         gI2x9G/DwR8sVBod0tclo+s0EyXOiljWqr/7nd0Q1gvX9anWoIaOo4MnlMDIYlFGPRsj
         3KnNUsWJtflM0X6TegI2/Ne+ywVSveq2kuDAZ3CzTTbpOpN9S0DKkq8JRp6582OnVQgC
         Cy/ZFRnUPCACpkItUHy9HKd5H4eXBQ39bPLtsJLWhjM0gyn2mNM6LaedBP3JXhn13/tg
         8T7ld5fbTCyv8S6l3A6uc6zgUecWm/t2U+mSKutRExY5Ls4syoD03aXL7skt/+UAKkaL
         5W5g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=vVXM0TTLAF09LIzVmTXQ/UKWy6xS4wCg51jRPUVpoQQ=;
        fh=DbCDaq05cJoNdSBkJOhMmvIRSdnHe/hgQ8hWvGDxzPk=;
        b=S7fOSTbMiQE1YMSP1yDVEgBOYjWsi/aSKkryMcXBmpXOYBnV3qnGKCXN0w7327O8sV
         Zkd9bQYoK4EPelANXqdcgMzoLbpWOT4r4fFvWQujstyPTTKjL8dWpscHJ43eMw+W/Cze
         JHaGZr1rtvTt76y08u18Dv42+Upr7YRp5QoAk+3wqWdYvJkHI+kPVlU5p/soGFb8R/pE
         VDVtvEmmNoNVty0UwaPw+Pp1CO/aPQP5Zlhp900LgaDPzFaqG5abIi1YTqsw0lHGANQ5
         raePK2Dx6RSqdHkH4pRvLxkXnZ8ZKZC82iixLZQ00oslG13ey8LC95rygExVyDSWdGr5
         xbcw==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20251104; t=1790286629; x=1790891429; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=vVXM0TTLAF09LIzVmTXQ/UKWy6xS4wCg51jRPUVpoQQ=;
        b=G6PpDXuXTG7dBbs1n9+RPj3GeS+11Ly7lHVA3kHaLo4iuefVwI/g2ljQB1uC1+Fwe/
         SSrooInOfoj5aZbd2Bv6q+DwVSiou+exn5PInNWJ4JnPgDvm4/IU/EC8wFkvdP8NQFOK
         CenpCAqFQorWIXz6JPkCl88x7puK/H6pB2TimdiA4w3rHNYGEQvPawIa96g3ikbB8Q0z
         z5vRGClXZjeUKZl7b5UdqDa4eQIhQ0NcXbm8JKPVR5Xk5l+nnBTUGeZOsLbjlU9KQRZh
         m6pXeDO+mqtRuEVsBGFaP7PHzifADfLFmdDACvAHbLsSMtwAR9AJ2S7rmnLRsAXBaiTx
         dW6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1790286629; x=1790891429;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vVXM0TTLAF09LIzVmTXQ/UKWy6xS4wCg51jRPUVpoQQ=;
        b=UiyFyGPyeMQ/Eos+30DjlYcLOKKM+/GLiJyqvlFNZB7BKAXPOmLe0e/QsiHz7eER9X
         PG3ydmfcTe1dZBNzu/gHpqiEM0zwUpTYK7cpVnyJr+z6YybzQbGpIRnl/P7gmkmKE3UH
         3Zuk67FuA8/DDwNgpdtrfFSdW0XeTi0jiFN2QmkcTQyTU/hg0FNYIDaBcX4XR9LIYGw5
         Ax0g+b2R6RciTbOe9s9WtMBU6r3TGgmrcnlVPWuSXDTunGwYX8jBDMx28jAxPUHonQO2
         F+WZjxapmWY4e37EDXbDWWj8cT5W39wpvbrJcl1dA6ut9bd7mvTFOTnyb4sN3elzDSyK
         yEDw==
X-Forwarded-Encrypted: i=1; AKwUvBwISRLJwYt6OttaLsL9o96sn0mGE9+dp+AB3ARWv9OP+M2AfdFeXYjrBEeAqRBadj5tK6KS@lists.linux.dev
X-Gm-Message-State: AFuF++nup3knRPM/sfDBuYm9AO8UOqL8l7E/CJAy6pttLj2gEBDLR7r5
	SA9o+g+TE9yAqJDjw5621ItvkFZNENx27UpuSgGVq5braLgikPExR9k+h36JjKOQH0+elitYpP3
	TvAHsdedP8EE2xd/Pxm45nqlMn71Ujms=
X-Gm-Gg: AYBFou01kH5eV6GvN/7Py7m0xvOqJKujBdw8jwpP1Y1JhoYlLryxr90NoWZosN5ecB1
	4IU4gQ8Xbmus12DMsikamDhFm0GtXv3b4WHEWz4/VpbPikkXM6U2sKq3HMJinjVZtzbVTVCFqT3
	hEMry7ByL9kql9+wzQEjfWgk5vGKvLDFN3AIDrha89EhyV9YgN5ai/Fy36ngXk03z81OM3RS+fN
	GQjM1Em5qhjqQMQ7T2SGwNaomsQdou+QgLoOzu1MUz12qpl8p4CGt/U1BTzsjGqQdmF4BnMKWoP
	WeeiMDz3b5Xn0zaD4pqWSP2ASjgvxzlb2hjeWMIYQIE0GpIIuepu+is=
X-Received: by 2002:a05:6830:6ae7:b0:7e9:eb13:d042 with SMTP id
 46e09a7af769-81780f98346mr3972638a34.8.1790286629265; Thu, 24 Sep 2026
 14:50:29 -0700 (PDT)
Precedence: bulk
X-Mailing-List: criu@lists.linux.dev
List-Id: <criu.lists.linux.dev>
List-Subscribe: <mailto:criu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:criu+unsubscribe@lists.linux.dev>
MIME-Version: 1.0
References: <20260924210121.87032-1-avagin@google.com>
In-Reply-To: <20260924210121.87032-1-avagin@google.com>
From: Andrei Vagin <avagin@gmail.com>
Date: Thu, 24 Sep 2026 14:50:17 -0700
X-Gm-Features: AclHuK_CXvl8UOd3XjKPautfeLtYEeast_Wrlhx5oTa4-IdhIApjUEZBzjtbrmY
Message-ID: <CANaxB-y9BBG6Dz3s9mqH4v+2g=6O-MHYW=AVFSkvcTNA9DnAeA@mail.gmail.com>
Subject: Re: [PATCH v8 0/7] x86/fpu: Restore and reinforce signal frame portability
To: Borislav Petkov <bp@alien8.de>
Cc: Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, 
	"Chang S. Bae" <chang.seok.bae@intel.com>, linux-kernel@vger.kernel.org, 
	criu@lists.linux.dev, Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org, 
	Alexander Mikhalitsyn <alexander@mihalicyn.com>, "H. Peter Anvin" <hpa@zytor.com>, 
	Andrei Vagin <avagin@google.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Sep 24, 2026 at 2:03=E2=80=AFPM Andrei Vagin <avagin@google.com> wr=
ote:
>
> The x86 signal frame is designed to be self-describing. The xstate_size
> field in the software-reserved bytes indicates the actual size of the
> xstate context and is used by the kernel to locate the FP_XSTATE_MAGIC2
> marker during signal return.
>
> This design is required to provide portability of signal frames across
> different machines. For example, a process checkpointed on a system with
> fewer xstate features and restored on a system with more features will
> have a signal frame on its stack that is smaller than the destination
> host's default. By relying on the frame's internal xstate_size, the
> kernel can correctly validate and restore such frames.
>
> This series restores and improves signal frame portability. The goal is
> to allow process migration across CPUs with heterogeneous FPU
> capabilities, as long as the process only uses features supported by
> both systems. This version addresses the original issues by pre-faulting
> only the required size of the xstate buffer (rather than the default
> task size), and includes cleanups requested by Ingo Molnar.
>
> v8: Address Sashiko's comments:
>   - Combine %ymm0 load/store and syscall into a single inline assembly
>     block.

Sashiko hasn't reported any issues:
https://sashiko.dev/#/patchset/20260924210121.87032-1-avagin%40google.com

--
Andrei
