Received: from mail-oi2-f43.google.com (mail-oi2-f43.google.com [74.125.231.235])
	(using TLSv1.2 with cipher ECDHE-RSA-AES128-GCM-SHA256 (128/128 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A948397949
	for <criu@lists.linux.dev>; Fri, 18 Sep 2026 19:34:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; arc=pass smtp.client-ip=74.125.231.235
ARC-Seal:i=2; a=rsa-sha256; d=subspace.kernel.org; s=arc-20240116;
	t=1789760064; cv=pass; b=iiNV9cRwG0T88Ir+pief+VooWhrm/goOGNDqX+tPof8ag+hLxtekuSW065nCd2+W4ObR7rcke+ESZi8cDa4BbWOs/VstO/oiFaKI+wVD+EGqJcqXhC9dEPTZgHA09RJ5gGhb3fxR9+O5iaBEdGFBf1BXPo1ietNjQeWHIUFKQSs=
ARC-Message-Signature:i=2; a=rsa-sha256; d=subspace.kernel.org;
	s=arc-20240116; t=1789760064; c=relaxed/simple;
	bh=UQgain9xD/FybNBG7EdHUaTe5mXW4SmgmoWH0dHKlGk=;
	h=MIME-Version:References:In-Reply-To:From:Date:Message-ID:Subject:
	 To:Cc:Content-Type; b=LEaw7TbBxQXAGiqLmlMImG4Lo4Ik91D68jNDIYYnfQUPg2qCBRjFTycnhYibbwTkzNq4Yw8skNoIt9IN+Mrg+JPhgQH8ItAJ/3ekgX66MI3soKyiLFZYmsaPB4ydmaR2z0BkLe9ScXmCwCe6HkCqVLMc+R/4sBVdSoM36If0u6s=
ARC-Authentication-Results:i=2; smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com; spf=pass smtp.mailfrom=gmail.com; dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.b=iztyTFh0; arc=pass smtp.client-ip=74.125.231.235
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.b="iztyTFh0"
Received: by mail-oi2-f43.google.com with SMTP id 46e09a7af769-7f4f0d298ccso410356a34.3
        for <criu@lists.linux.dev>; Fri, 18 Sep 2026 12:34:20 -0700 (PDT)
ARC-Seal: i=1; a=rsa-sha256; t=1789760057; cv=none;
        d=google.com; s=arc-20260327;
        b=btdzlROTfTBb/jh09jxSX2w0cpfcKWCvU306I+7Iynq0SWPoQvMitBe+uJ9DEbdoXZ
         5Ev9vM5vMDGqofOlU8VXW6Ujy3GP8JEuKhzygQ6IMzn3J6EKTTotJoB8W8g8YCU/Xa0L
         5iI01Htqluq3/RV5ZYAew54ATIf/OyDjkHpEEKTKVZ/FEjOCm5iItW6XdBWtT1ck4p9O
         T0cgbeZHWhZkislo4bJk+2o4SlCXq7YPJx5zC/oIEGl+Hfxpia6BpHYcAeipRvb12H7g
         VZeljLFopY5QwrjtZCb0wrKYES6SJf/6OwAcd/gN8tsSwws3N2FfAyDRWhfTcu5B8Z/M
         UkZw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=HEBRqIsSTQzd9rKLEVseklIX+CL9gWoia7ir8tJPSpA=;
        fh=mgYniGPKdnZiB0984YeDn+wYPCijwSVmgYoq88B4kEU=;
        b=mSsZEp57F+4qYfYjk+M/traHNTJX1fhAJoX89NEvAiBnS92FOxGG0yV6PijFGqE9FN
         KhyRXvetgzAp/mvD9MeuRAGu6eD5pz7Y5mRh1FF6EoiYWMyrnC9psVXT4stGZZeUlEvy
         D8S1deDshNAI+kz4WMXqR2IN7qpErlZld2s/HK8AbJyO5Ki1q7XHqIwQw9kQY100Ong4
         9zh0wLIYADKKO5qbmK/0Mxx8KxYfym1C24wTOD0ZHwlh6ojPumfa5ahnNoYmbmWmLeYH
         lYifb6C9bR2LdAAHFbSSoakbKkJxT657S/T3DP/F9eqY3R9E+Ts6gUP+VbKsET4Yu7Iu
         OGMQ==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20251104; t=1789760057; x=1790364857; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=HEBRqIsSTQzd9rKLEVseklIX+CL9gWoia7ir8tJPSpA=;
        b=iztyTFh0GuFnRU9wgU+10zY0XQ5bFEUM25HjS/y1rby1wB+Iw7HNR7KmsghIhz4RUa
         r7FcRPMPK0OYn+9JOs/qAZtEh7zR7+cZimcrEmpz7dMlaok5kUxwWcCsRL+SCfNXgJDy
         bXINVBEz0cQBFYfSUN99j4lu2fSQejucIWR9L4BZbxIQchioXxyg2ifSW0pEx/NCCJAr
         SRB8PN1F/S3SmjiKcZyacMa/ARztP6SweukDNnV/0WDxif9Zy51OMjnBjxKx0cXll7lR
         2SqGZqhhLZOMu7iB7GKsigLtV7sDbQpN0UmkoGBczhd6fiTpKCR4BSxccW/4OtI82IDH
         Yf0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1789760057; x=1790364857;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HEBRqIsSTQzd9rKLEVseklIX+CL9gWoia7ir8tJPSpA=;
        b=iqUjtRIHehuA5JEf8RnKEQCAyJb8mDi5dpOBwXY3OJTkqCViW9STf5O5wFu1OTbh5p
         I9nlkaNv9vZblTOYP2Wi00XBAINS9BScPT1Vnm6Sc5LoikAgzjMIBu5iQGNkoobMIY35
         ou+KSCl9mGqQPEultwg5mFy/zgjEB2V5aSLvDE5ZWZegvrlLWqMIgAFjlqJSrT5yty6x
         3tzYP6y2AsM2xoVfoExD5SnJcBaeUq9PQTNRfuLoYvDOexGzFUzt2G3SD1HH47rKYtpe
         ropj6R5+SW+mpPS0YJcvarskfk/fvr1F9hIAzbnH1mECVzk1QmXVUVZ2a90yzRtCPq27
         CxKw==
X-Forwarded-Encrypted: i=1; AKwUvBy050KByeuc+cuJi27b9SlCkPehwAcaowhqobyyj2SGPrOXlVkcOmSt9VFbmlKKkh/2thKi@lists.linux.dev
X-Gm-Message-State: AFuF++mo5rypyauLo3On1VIGWG31QTasIsspKx8ZN5bwNBiaI7e+u2EQ
	eqPAlb2ITIeZx5UzY/rZh8VF6XTGiYJwnjwgvA5jEGStYWYw5F43YfdMaUzKYVdaz+CNWVjRML+
	KQ7hncwFDpvbaxeXEGE9Th7yoV7jxhMAiLXCl
X-Gm-Gg: AYBFou2tfXhFUiCHSLiRWtINcO/rInSWN6f2rKTjCTQztOc1kz+LyD+wTcqTWfXz0gA
	n99naslc12aZgKM62XUGvVDzmwyvCN9R04n7aJrNpApCIHjiC6jzzXza9unwpd0N3ble7XD7PvF
	81nrVY64/yhOEojIPqsi+RUqRHLpk5y07uvC9HfsjlpZQg3zbl54VNhH4vFUmP8ZRGPsMS1UMTa
	GbofWP9VoI/SPjgp4XIuaY9pCY5blkfEAiZvnu9javbk0uANNp2DY7LYxatqyWlLIOAf7mYON35
	lYScocTdqK2ShduMaGHfH7ii9WomYzW2ivTwt6v3HE5dM3km54SHKg==
X-Received: by 2002:a05:6830:442b:b0:80a:3b3b:8ac6 with SMTP id
 46e09a7af769-80de21ccc78mr3969164a34.14.1789760056866; Fri, 18 Sep 2026
 12:34:16 -0700 (PDT)
Precedence: bulk
X-Mailing-List: criu@lists.linux.dev
List-Id: <criu.lists.linux.dev>
List-Subscribe: <mailto:criu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:criu+unsubscribe@lists.linux.dev>
MIME-Version: 1.0
References: <20260916232310.490786-1-avagin@google.com>
In-Reply-To: <20260916232310.490786-1-avagin@google.com>
From: Andrei Vagin <avagin@gmail.com>
Date: Fri, 18 Sep 2026 12:34:05 -0700
X-Gm-Features: AcwNN1XBjtAY4JmZL80hB75m38P2dFxrS_EkCVTxa576ED4_RWNFA_zjY0lNJ3U
Message-ID: <CANaxB-xJYd+RQ+-a7TOE4=_FkTL_PjRSHcvLRWnNubY-XTMSjw@mail.gmail.com>
Subject: Re: [PATCH v6 0/7] x86/fpu: Restore and reinforce signal frame portability
To: Andrei Vagin <avagin@google.com>, Borislav Petkov <bp@alien8.de>, 
	"Chang S. Bae" <chang.seok.bae@intel.com>
Cc: Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, linux-kernel@vger.kernel.org, 
	criu@lists.linux.dev, Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org, 
	Alexander Mikhalitsyn <alexander@mihalicyn.com>, "H. Peter Anvin" <hpa@zytor.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Sep 16, 2026 at 4:27=E2=80=AFPM Andrei Vagin <avagin@google.com> wr=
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
> v6:
>   - Clarify struct _fpstate_32 layout and reformat documentation per
>     Borislav comments.
>   - Add Reviewed-by tags from Chang S. Bae.

Sashiko reported no issues, all patches are green:
https://sashiko.dev/#/patchset/20260916232310.490786-1-avagin%40google.com

I think this series is ready to merge. Thanks to everyone involved.

Thanks,
Andrei
