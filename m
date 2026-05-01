Received: from mail-qt1-f181.google.com (mail-qt1-f181.google.com [209.85.160.181])
	(using TLSv1.2 with cipher ECDHE-RSA-AES128-GCM-SHA256 (128/128 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED9643624C3
	for <criu@lists.linux.dev>; Fri,  1 May 2026 20:50:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; arc=pass smtp.client-ip=209.85.160.181
ARC-Seal:i=2; a=rsa-sha256; d=subspace.kernel.org; s=arc-20240116;
	t=1777668649; cv=pass; b=YgJnO94Qg0cQ1z+KO9qeyBlhnNbEhBbrYHEOnvU1899rlYM26PYAi5wTmkMJLF0xPOa5P9x6/NITo3yabcjE/87mxKIkzj+x4A1re1DYT2xTQQG2VMs9V2TBqq2zYF/pslmN0OTbEiWEy4wdzhVx6aAfRTPb/3iK/gcL8SuD32M=
ARC-Message-Signature:i=2; a=rsa-sha256; d=subspace.kernel.org;
	s=arc-20240116; t=1777668649; c=relaxed/simple;
	bh=Y8DnUMJtB/9SdZbO1iWIKt9PLqgioxwgKgi17q4zI0k=;
	h=MIME-Version:References:In-Reply-To:From:Date:Message-ID:Subject:
	 To:Cc:Content-Type; b=R35/BGzIuH2fJqJPyxXzFIKH3iYt9GJVqxzyG950DCEzkuI8ZlaAcr9zE0rci3uGNiWGL9REIzx5X4n5OOEOz2iOSlvO+w9nV9QUtRQwEY8o5Tl4UBG7PoKKVFGfkY5rpAsOoDH/AkQ+JIi0G0iiyf2MJDyV5tnBJrCtvqsXaEs=
ARC-Authentication-Results:i=2; smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com; spf=pass smtp.mailfrom=google.com; dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.b=bhIpgr55; arc=pass smtp.client-ip=209.85.160.181
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.b="bhIpgr55"
Received: by mail-qt1-f181.google.com with SMTP id d75a77b69052e-50d6b393d60so166151cf.0
        for <criu@lists.linux.dev>; Fri, 01 May 2026 13:50:47 -0700 (PDT)
ARC-Seal: i=1; a=rsa-sha256; t=1777668647; cv=none;
        d=google.com; s=arc-20240605;
        b=NcF2YYNJCiVX9wNurXUyvbsNJi+gfIKXVGpEmTkYL7W3MwQZbexZdztMSPOxkXucwk
         GKDuxN6Rz6CcOEuqCU9TFRnw5J0KdplbemltvXxi03dI923FkVL7pcnN1dN2TzBQPi0F
         X/RV9IviAB5HwKIRcq2iEo9prX7pdCbucE8IXvvEylj86AdKT1g9m0SvjgglsGc8Lc9z
         41dGDk6q2FtqF1vJB4HLikI+/7aC4S5YIqmygolytZhTXOkntG75d8rGRelZWKC2Rd2/
         RNRN9ikxEG23eJsLj6t3tRfHRu9+r3RgOSkOZiQgZkx165u/CvtYTRbQ9cTG/6wERObm
         vPLg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20240605;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=dLeNVROK1eF7ljAIfPrkdINek27dKJxmmQ8JNE05Atc=;
        fh=R2AowXX8ynFoM7GmoubtoFfCUTo3lhcUaGo0GGYqYGs=;
        b=ADt06fmV0QE9FIg4kvs0xrBXmPPawS9bOSPjAxuAaXV94PRvv1qFxx17s1y05/ignk
         I9oMO6EhfkJ4XTihHXtHsHDzZvBLdsbV6dYa2SvWt3yH65GL4PeD/7YpwkWDnsmr4WGS
         d9u5WBYL1QWUTdBchQvBdFeTS822jrj5XLhcmbji0TmFWhBfFKNYjuOxd8lS6hLHQ6Cp
         /ecEXyTt9syyyQb6hnBTavs9XzkHiQbwS8zkbx2aR73VPPEaI3maSH7flwFYZkTlDjqo
         aphkmW2UjKRaThvj50GqIcgn7MCKSCMtSVx8lRt2Kmkdu4jrv0Qw4qrIbCndf3GOpIyV
         1ccw==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20251104; t=1777668647; x=1778273447; darn=lists.linux.dev;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:from:to:cc:subject:date
         :message-id:reply-to;
        bh=dLeNVROK1eF7ljAIfPrkdINek27dKJxmmQ8JNE05Atc=;
        b=bhIpgr55+mOr10DHu3dAILwmxEZo9ULotRNVy2zc25sBflfa5+bn+XLq5XfF+HJ41/
         vRcsXXjUjYjJ4RJM/d0geWCxreQI/bxQJil+umIhwpOqPp1gueFSrjibwzJMQeyvmju2
         rbjR5+SybNJgcCdQdRt8UvabkRyi/XClHm5GMO0a9OoIpZBtwOG2B+mcktW00K4OYRHg
         pblBcEQw20Zd0FSTmQd66iiMjA/KY6d4sJbS6UQVptP30UNiXW+nEAIq1xURJeLsw368
         hQK5Yg9n1QCWA43nJ6+7SVdyuFge1Tgwp37XeLr4QOAd5eLlg3EjELtSO30MQdwgjesc
         1Xmw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20251104; t=1777668647; x=1778273447;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to;
        bh=dLeNVROK1eF7ljAIfPrkdINek27dKJxmmQ8JNE05Atc=;
        b=ZVScPScgKalD7G+HXfJZmjjp7XaXnXPF+ygdp8cCbRKhEHZ8s7osyffjyHScY9r7Jt
         0/RYvuHDLWeDcah1IelIScjgg1ONblSl7kyRGaQXxJKAd+Lqcd/V8C1WM88RvbtbNC+w
         2EmYh0T8KbhE7vxBhX42RNAV/d2aaoYuc40cYR0bk+pw9yvurI4QvFESLJkKOZSEbV80
         4LahD+06QJhCrRnBNmOKw+UrXtrmbYTJ8w+hz/HIZOOPIcmlhdlp+BCSQ+LL8o7Uiqg2
         XexxLaPGM/RkDYH7vTLupCuc3PXO1usTRdtKbeKUpf16plIQcSRjeN8R5keD6O1zsoQm
         UXaw==
X-Forwarded-Encrypted: i=1; AFNElJ/KTrL1ezj1HYLvnFLyHlTaTstPPS3bhGOAqgEyn+55TrInU1iH8gZw/UtKpWsKVqdBLKcT@lists.linux.dev
X-Gm-Message-State: AOJu0YwL2BIVwJrJE9q6XEzzC3Ud6XSlYIYpYGwX/api7IqH3l3NWwA3
	XkAD2bf0D/QrqcwP66GFYagkv6i0ZIGuX79TB5OZTVOpakk1LsU4ZxTkI5Byctqh2C9MUqtvcab
	7m9ErBwsnrWGjY0g1V72vbxqdygBk5lDVNuDAV7pO
X-Gm-Gg: AeBDiessH3XhN1E3eNADTUyLOKXi0FP8XHIOfrO2G3jONVR7FX5pYhrsgpwEZHctiT9
	flSB5zmCWzdWDDf5KlRtRPpZhSSZSf1MqcH63mcCmiGnLqFn1JYEGGTeDfP4ZU8JCeP3oiblZ1K
	MldaZ/23UvuHiVeo5B1RICfXCSC+Za/8NGz4Hmp/cm3ZyLJLjuHHulzRhlTExT7rlj1tfyLUlLU
	JbzRyBve8RkBIbHta4rMRIgVT0tiKn8ve681jdOpRbFT73W5ouqztsmvBbc4FsFOLnGKiiB+anj
	jf4KI7+c91tqbDpQoTpC/LOs8A1U
X-Received: by 2002:a05:622a:4d93:b0:4ff:bfd9:dd31 with SMTP id
 d75a77b69052e-510730c9c82mr1115161cf.5.1777668646571; Fri, 01 May 2026
 13:50:46 -0700 (PDT)
Precedence: bulk
X-Mailing-List: criu@lists.linux.dev
List-Id: <criu.lists.linux.dev>
List-Subscribe: <mailto:criu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:criu+unsubscribe@lists.linux.dev>
MIME-Version: 1.0
References: <20260429000623.3356606-1-avagin@google.com> <7c2681ee-a53c-402c-8947-e7a74f8720c8@intel.com>
 <CAEWA0a5zwHKP51V90A3J960e3o3pdVkSUMYwRJaxiD-fkP-JcQ@mail.gmail.com> <02a4adb3-8829-4681-b170-e3a2f44bf11c@intel.com>
In-Reply-To: <02a4adb3-8829-4681-b170-e3a2f44bf11c@intel.com>
From: Andrei Vagin <avagin@google.com>
Date: Fri, 1 May 2026 13:50:34 -0700
X-Gm-Features: AVHnY4IRsFbySZWSmvVxQmYenpaVUpBgFxrPv6QcBgfT3XOCDvCHF46HgNDL53c
Message-ID: <CAEWA0a5=S+C2pdViHPWykvG0Dj4hbuKFVhSnEzpPWoyOh4oAnQ@mail.gmail.com>
Subject: Re: [PATCH] Revert "x86/fpu: Refine and simplify the magic number
 check during signal return"
To: "Chang S. Bae" <chang.seok.bae@intel.com>
Cc: Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>, 
	Dave Hansen <dave.hansen@linux.intel.com>, linux-kernel@vger.kernel.org, 
	criu@lists.linux.dev, x86@kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, May 1, 2026 at 12:13=E2=80=AFPM Chang S. Bae <chang.seok.bae@intel.=
com> wrote:
>
> On 5/1/2026 11:44 AM, Andrei Vagin wrote:
> >
> > I've been thinking about this more, and I believe the claim that XSAVE
> > offsets can differ across CPUs for the same feature is inaccurate. The
> > XSAVE standard format uses fixed offsets specifically to allow migratio=
n
> > between different CPU generations. If a feature exists on both the
> > source and destination CPUs, its data resides at the exact same byte
> > offset.
>
> There is commit ba386777a30b ("x86/elf: Add a new FPU buffer layout info
> to x86 core files") for this reason:
>
>      ...
>      The XSAVE layouts of modern AMD and Intel CPUs differ, especially
>      since Memory Protection Keys and the AVX-512 features have been
>      inculcated into the AMD CPUs.
>
>      Since AMD never adopted (and hence never left room in the XSAVE
>      layout for) the Intel MPX feature, tools like GDB had assumed a
>      fixed XSAVE layout matching that of Intel (based on the XCR0 mask).
>
>      Hence, core dumps from AMD CPUs didn't match the known size for the
>      XCR0 mask. This resulted in GDB and other tools not being able to
>      access the values of the AVX-512 and PKRU registers on AMD CPUs.
>      ...

This is a different; here, we have two different CPU vendors where XSAVE
layouts differ. The XSAVE layout itself is not the only reason why migratio=
n
between Intel and AMD cannot work reliably.

Thanks,
Andrei
