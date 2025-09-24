Received: from mail-pg1-f180.google.com (mail-pg1-f180.google.com [209.85.215.180])
	(using TLSv1.2 with cipher ECDHE-RSA-AES128-GCM-SHA256 (128/128 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22C8F230BFD
	for <criu@lists.linux.dev>; Wed, 24 Sep 2025 05:43:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.client-ip=209.85.215.180
ARC-Seal:i=1; a=rsa-sha256; d=subspace.kernel.org; s=arc-20240116;
	t=1758692609; cv=none; b=OuLJpZRiv/JCE4+kjB/AKFEhMMdEf93skgeqMLugFRP2308vjeBHa3q6VIhJ7o8EteaAqNfLOyjRskzO6rxQfOcfWG0L9G6Z/WCGemY+UwxxCMeZIcb2FAOoyqhvvNF2R2YshmVmOfuW1dYZYhdDfcHIL60jxQ8ZzTuE0KH9A3o=
ARC-Message-Signature:i=1; a=rsa-sha256; d=subspace.kernel.org;
	s=arc-20240116; t=1758692609; c=relaxed/simple;
	bh=eVKRYNz+9OkPvT9tXrrrVAlzVnDxhA+MEnrtGv75nDM=;
	h=MIME-Version:References:In-Reply-To:From:Date:Message-ID:Subject:
	 To:Content-Type; b=VROceTw43+ARWEFqYeGIuNo9nYuCyKUJFjxqV9QPHiLDqI0c8WMnJGqtVqAY+M3EoWHMI59CCV1WI8jT+zK+63QnfZx/t5AjBeq8kWTXRLQVzym8+Z5sd98ONiDLykDqFUQ5xR66RXiPFNcztjVLyUn+5xZD4APv2qTvSMQL/Ec=
ARC-Authentication-Results:i=1; smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com; spf=pass smtp.mailfrom=gmail.com; dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.b=YxNSPt01; arc=none smtp.client-ip=209.85.215.180
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.b="YxNSPt01"
Received: by mail-pg1-f180.google.com with SMTP id 41be03b00d2f7-b49c1c130c9so4354419a12.0
        for <criu@lists.linux.dev>; Tue, 23 Sep 2025 22:43:27 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20230601; t=1758692607; x=1759297407; darn=lists.linux.dev;
        h=content-transfer-encoding:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:from:to:cc:subject:date
         :message-id:reply-to;
        bh=eVKRYNz+9OkPvT9tXrrrVAlzVnDxhA+MEnrtGv75nDM=;
        b=YxNSPt01b1asny4WLlyTrNg5jsRnuIo7oAWpP6buRVpIOiVdJSd+oPFsuKP6SAdTZE
         mx8rxUimOQrxMZtbXRZSmMz+Pa3wXVzJe1m2pNxGudVMY6kbpdonfJeBe/+dodIjn4G1
         +sNACuDmGhQKd+L4ER6uY6NRCpQo2h+Yjmlf1/ObmYehF1rdH1YcS5o3FpwJjMaJf462
         X1HQH9JkmS5rRyeCx5UgmKKuvDhkSMwH2iBuCnNihNNZdd+UGBCIYCrBDbscQQM1fpro
         Q8c8S1s4hHgeG921v8LzC/UdqvvTWn9q0/nMpsfjIbRMjBN+0S2vfH6VVKaWbGakhA02
         Lphw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20230601; t=1758692607; x=1759297407;
        h=content-transfer-encoding:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to;
        bh=eVKRYNz+9OkPvT9tXrrrVAlzVnDxhA+MEnrtGv75nDM=;
        b=HfBts8zIPnPsmSmGc36CxD/RhmcPrLqV6vBDUriFJtdEchYdxs0wYbV97v3xz42gQo
         gJv25GhuhCdQK/j1X1z+pbofAU19IbsBU/R9BVN4KkdAfcEtDG95VK4ZZLux+gtDRJft
         wln6QD3WoVwcLves839+zA8s7AhepXyexnNMwBjVmUGjtKi2m3PfreCSSoq+L893nRVk
         QHaYNv4fTMqYml8aTQId2J7f5hUm2bTCq/diqFTr4lZQ+AcIQ9Cndsx/hoMgbLddj1m2
         L0KB4J8doQUCJ3t3PBjRADfA1ndABcdpjO24aD0kvfOj6K+xNyIar+uTfT16awG3IooX
         psjg==
X-Gm-Message-State: AOJu0YxkPLaoHVbuIIoD4avN9BOYbN87hm5Buj51pXUrBntvb5t79KYB
	Wm6yEX/Kp16OhygMOpZDrq4Uld5zBVKHkrdXpa8AR79REH/64suVxtts5xFcBECLME5uA47z4G7
	Spqnfj4+ZVHEJFQaWzbRHTlz44NLSiGKWhmBh
X-Gm-Gg: ASbGncvzr6d0eBOySLVtZ/1BUF3AH0IESOGhlqCPumzX/qGsrDppF0LGIETi7OJfTZF
	qz4glEh7PlGbmXYY/A88/aes8KwX837CzvWILLZBNWOIdmYAmwAiVGANJt3Jtu6vsn+uyRWa73S
	Xer/XDl/icqnu0IxGx6grIboivvwM1JQgJQ+/IwY7xGttk+lwzyYn7JmxHMpaDEnuxc9iZfWH85
	UlvU/eweA==
X-Google-Smtp-Source: AGHT+IH9T0x4PBpwQFOWJgBeVb6NfR4GSBu6z7SvbLYbtoTPUFwbCp96dD/h/AcID9jspO6P7xjVergpjAxs34forKM=
X-Received: by 2002:a17:90b:562c:b0:32b:6cf2:a2cf with SMTP id
 98e67ed59e1d1-332a957726bmr6324385a91.14.1758692607146; Tue, 23 Sep 2025
 22:43:27 -0700 (PDT)
Precedence: bulk
X-Mailing-List: criu@lists.linux.dev
List-Id: <criu.lists.linux.dev>
List-Subscribe: <mailto:criu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:criu+unsubscribe@lists.linux.dev>
MIME-Version: 1.0
References: <calendar-0f03b80a-676a-424a-b295-3bced1e6596e@google.com> <CAE1zp76eHKY+nSwr_o6OQHfYDkTjSqvQOwrybZWYfhvpmiGSwg@mail.gmail.com>
In-Reply-To: <CAE1zp76eHKY+nSwr_o6OQHfYDkTjSqvQOwrybZWYfhvpmiGSwg@mail.gmail.com>
From: Pavel Tikhomirov <snorcht@gmail.com>
Date: Wed, 24 Sep 2025 13:43:15 +0800
X-Gm-Features: AS18NWCqMNjys8_GDEsaMIsCDYX7zuLr4pWqIXc_QwOnttmX1LyWBGAyvs5mf-8
Message-ID: <CAE1zp77jkuF8CSTKjyJFvGiAb=5ca7DwXYBmciFW=DmZef5okw@mail.gmail.com>
Subject: Re: [GSoC] Checkpointing files on Detached mounts.
To: criu@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hello all,

Sorry but we should switch to microsoft teems as in google meet I
don't have recording rights.

Here is a new link:
https://teams.microsoft.com/l/meetup-join/19%3ameeting_ZmU3Mzk2MGEtOGNiYi00=
ZjJmLTljMjctNTcwMDUxZTBhYTU2%40thread.v2/0?context=3D%7b%22Tid%22%3a%220bc7=
f26d-0264-416e-a6fc-8352af79c58f%22%2c%22Oid%22%3a%22f8aa5aed-aed3-456b-b1b=
b-d340e61dc38b%22%7d

Best Regards, Tikhomirov Pavel.


On Wed, Sep 17, 2025 at 4:44=E2=80=AFPM Pavel Tikhomirov <snorcht@gmail.com=
> wrote:
>
> Hello all,
>
> Bhavik Sachdev has been working with me on the Google Summer of Code
> project implementing support of checkpointing files on detached mounts
> (https://criu.org/Google_Summer_of_Code_Ideas#Files_on_detached_mounts).
>
> This is an extended timeline project, so it is not completed yet, but
> we are happy with the current state of the project. We want to share
> what we've managed to do so far and what difficulties we face on our
> path.
>
> We want to invite you to join a virtual meeting on 24th September 2pm
> UTC where Bhavik will present his project.
>
> Join with Google Meet
>
> Meeting link
>
> meet.google.com/tav-akxo-nxw
> [GSoC] Checkpointing files on Detached mounts.
> Wednesday Sep 24, 2025 =E2=8B=85 22:00 =E2=80=93 23:00 (Malaysia Time - K=
uala Lumpur)
