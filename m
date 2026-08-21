Received: from mail-ot1-f41.google.com (mail-ot1-f41.google.com [209.85.210.41])
	(using TLSv1.2 with cipher ECDHE-RSA-AES128-GCM-SHA256 (128/128 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83D4E3769F8
	for <criu@lists.linux.dev>; Fri, 21 Aug 2026 22:00:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; arc=pass smtp.client-ip=209.85.210.41
ARC-Seal:i=2; a=rsa-sha256; d=subspace.kernel.org; s=arc-20240116;
	t=1787349657; cv=pass; b=LCwheQAgUkLLcH7v6lFwYYcN/P8ZluOe5/wgyE5n5ihc3S9IAimSpNtW9wIF4VyM31i8RPovIJu6ukRMR3X6jN1TtGEFOc4czMEfnyzJ4AV3G6TPw5V0xqQtSM0nZghcAnkBZ4dIX/i0MBiFHXpdARek1QxSYmI+rCpbzi2iYL0=
ARC-Message-Signature:i=2; a=rsa-sha256; d=subspace.kernel.org;
	s=arc-20240116; t=1787349657; c=relaxed/simple;
	bh=X+RlFoaBRNxfkneUH61ohw9twYQzjOy8PpaQwhfCioU=;
	h=MIME-Version:References:In-Reply-To:From:Date:Message-ID:Subject:
	 To:Cc:Content-Type; b=heTo6+5S2Iki+/xHpdxb3v0TX6i7xDB2YdJrlSOB+VdMP4P17REx2lLB1jSRZ6GXJ/12XNwoEM4skXpXSqWGEjWZ6OhWIXV8z9AOl9KCwXQ3tFSu+Jz8rJ5LqliSiumWZLMVmjs1t6IxHTYRxiiLlkDkFim21VbYKbrTz9rt57Y=
ARC-Authentication-Results:i=2; smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com; spf=pass smtp.mailfrom=gmail.com; dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.b=bvBhdPFY; arc=pass smtp.client-ip=209.85.210.41
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.b="bvBhdPFY"
Received: by mail-ot1-f41.google.com with SMTP id 46e09a7af769-7e6b5737bb2so1903377a34.1
        for <criu@lists.linux.dev>; Fri, 21 Aug 2026 15:00:56 -0700 (PDT)
ARC-Seal: i=1; a=rsa-sha256; t=1787349655; cv=none;
        d=google.com; s=arc-20260327;
        b=IaisikamecHh4m14aveiE8Fh5vMP2G8AzPC3RzYVLo8Kz7BPjDfmRhMbrmyY9Xmv+p
         w4F08t5xK6UWGLhA2PQPf5zbUHiM0CL9kIFK6ftwFuOCObsLYfWbnRcxE0Dze7hny6mw
         VRiQ+zKzUj6GHwAQkSsJMDe79eLZNZIHL8h5S0fk0UCRVr7EAhdGIDNYKVuqmR9GLSII
         8tifQOXdY5EJ3fbMRECD03GYWF28IFifeNtPAE0S7qSuu7CYTClm2TW2x9MttLCf3Cqj
         eCT4WuN2TP9vteqETDLXNf23tCfRbAdwvyER7owT0l6QDEzBslTPOs81dBWpU6AlZeP3
         RgKQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=h6UvCYB/cJAVYekW/5no4hDfRdMXx1n872W2+5ILQo8=;
        fh=dguef3qEzraBZsseTWb16jJ3/JqhkZwXBsgWAMP2PVY=;
        b=Ky72zIMJk9dHGwXT2mlIBZ8rl3mb89byHtW/TudBNuvYQHxcbQLr7w9QHmY2Nji3bS
         sfXNN8+RQYTb4XtJiDQcVRIx6vkHZ4Hvjwp2n5dJsQPhyHwWmjDCuritPqb7NB3WrEZO
         HPS8X5rx1MEHVowLpByDjX0n6H56Spm6cM/56HOdHcUa5IeH6w4sevvpUGkZR9RSNyuH
         etVQuY/9Q3ytfaS/q5ZKftVMbdHabG51BHWckl0hfjEYB39ZHdDoqQ4XMSCnTnqtokG6
         3hbWlkVfhrb2cqkIaDaf51F2ts/mG/bxpSPXiSM+0sumvkqbNgULpKtPUgqYdzd3NgrK
         AJ8A==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20251104; t=1787349655; x=1787954455; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=h6UvCYB/cJAVYekW/5no4hDfRdMXx1n872W2+5ILQo8=;
        b=bvBhdPFYxKqcw3RCFuORIYjcOwTMsO88BJWTRokiEoTFYsiF+26PiN3D7OaVE3gM4i
         fYDfRFj1E8B3e2JeQvHrFEP09vvSqqnvY71xICO1bF0Rj7W4Ryol3z0/wmmCo+C8jCII
         KoTisPfSu+64llr2hVWYP1PDe77cNAHNtvE5FJaIVlaOW421Lxc1PMTJx8SqpTsJ54U3
         HLSSfIz/lJfVQsa04G/xREKqhm3r60W5MsQe+5xRuQXRONwIBybUPn6nun5fm72O8xvY
         ks4RwIrW17u9iNIHt9Y9m0/AsmKf9WBf6fBMTeE/JrX7b5EO2KnTgiK8PC54PAltt0Pu
         O6dA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20251104; t=1787349655; x=1787954455;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=h6UvCYB/cJAVYekW/5no4hDfRdMXx1n872W2+5ILQo8=;
        b=rqyL87wkS0vso0FnHnXbFViphqIfy44GihLXIF4X6GK1jFeSDRKrpSoCjHm7F5hCSw
         EloVMHFTctdO0W1MLBIRCoiGA0BMz5tk9vGF4rTiQO+vbxaE/B8zblgztLFoYimMqC+d
         8Kv9AJ+SgLtztdUggw6W1pIO6dWrYMdDH0k7bjnTZfF1hlv47tU7rFRtCVbBYkPVeOEt
         pGJWBnXQQBOfpiZO2lTL/6NvdTGKN5CEO3inGyd5QGMCc40oGsUbl/CerTh7Jm38ABtd
         RhQWbu9Yfniem7iK0YpGwzfXze2LYbrIe3/sxyzbiHCp+vz3W6iLxn/MPY6U6/xUBJkO
         Joeg==
X-Gm-Message-State: AFuF++mJEIw5iyWNTaKB5Hs1MOAC8TolKMd6BMUe+7urxT9QlCv86Y+Q
	VzvGx4/m7DIgzTgVGPmJd/jqSxpJ0zXto904WsV7x2qAsX+kAj8ZP9q0ONWJMcOlrk+g4iPmH1a
	LdqLlJwg3+d+lP/xq5w5ZRdZs7L4npYU=
X-Gm-Gg: AR+sD13E2Jil2u8r/i8MOOU73KHco/buE/Z3TwPZI226J32VZS+yQfzF0wzOvx6IxRF
	g5GJj7T+0dgJA3+EYvjjf6zf9t1HXYm8p8GHgtu1GaVZ1fIWDh8Mo0Em//CbAzMws9UiXd1shZZ
	/oOOwb9tgS0oBvLlMDMP2Mt4Sa7NIbeN1tPGvMyFgarkRQEtbfjkw8kw2pdfhDoTIncrJJIDdLk
	3qXqBXUHD1jE2m9Le1kF74j/uiyaIefXs0HnKZC1MTPAUySYYo3rT18HihyWoeekbqRkD5xHpAB
	Z+IoPUPPD3Xr4Gsg3HNitEFlVFjte/quGfdmaEeHnYPbbdBby98Jog==
X-Received: by 2002:a05:6830:3c90:b0:7f4:2418:7ed8 with SMTP id
 46e09a7af769-7f4619c638bmr12342877a34.12.1787349655324; Fri, 21 Aug 2026
 15:00:55 -0700 (PDT)
Precedence: bulk
X-Mailing-List: criu@lists.linux.dev
List-Id: <criu.lists.linux.dev>
List-Subscribe: <mailto:criu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:criu+unsubscribe@lists.linux.dev>
MIME-Version: 1.0
References: <CAJCj=fe4-KW=KvfCzpyD2v1GMSRjkyF=pnSxQHViY_1vE388Xw@mail.gmail.com>
In-Reply-To: <CAJCj=fe4-KW=KvfCzpyD2v1GMSRjkyF=pnSxQHViY_1vE388Xw@mail.gmail.com>
From: Andrei Vagin <avagin@gmail.com>
Date: Fri, 21 Aug 2026 15:00:44 -0700
X-Gm-Features: AcwNN1X3S7dAt09eXUw95XGwGUYQrKCfifNVjt-kp1hFm77CmYybp83HjTUeKPU
Message-ID: <CANaxB-wgMkJo2XO9dcOGw62mEpCMw5uGHHQZW49r+qU3rt3vBw@mail.gmail.com>
Subject: Re: Regarding New Contributor onboarding
To: Rohan Pattanayak <rohanpxquantum@gmail.com>
Cc: criu@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Rohan,

Unfortunately, we do not have anyone available to provide mentorship at
this time.  However, if you are able to work independently and produce a
valuable contribution, we will be happy to review it.

Thanks,
Andrei

On Fri, Aug 21, 2026 at 10:36=E2=80=AFAM Rohan Pattanayak
<rohanpxquantum@gmail.com> wrote:
>
> Heloo all,
>
> I'm Rohan, a CS undergrad looking into working with CRIU development .
> Been reading through the restore path this week, starting from
> #3019/#3018 and now looking at #3020 (VMA iterators).
>
> I left a comment on #3020 about the duplicated list-walk logic in
> restorer_get_vma_hint() and a second instance of the same pattern in
> prepare_cow_vmas_for() in mem.c, wanted to introduce myself here too
> since I think this is where the team shows up for daily headsup.
>
> please do let me know on where to start contributing usefully.
> ;)
>
> PS : been mailing using the app so got bounced a few times....
>
