Received: from mail-pj1-f48.google.com (mail-pj1-f48.google.com [209.85.216.48])
	(using TLSv1.2 with cipher ECDHE-RSA-AES128-GCM-SHA256 (128/128 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7314A13EFE3
	for <criu@lists.linux.dev>; Thu, 14 Aug 2025 07:08:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.client-ip=209.85.216.48
ARC-Seal:i=1; a=rsa-sha256; d=subspace.kernel.org; s=arc-20240116;
	t=1755155291; cv=none; b=VQrvk/KYCFrhLnqR1VTgBW4He+nzaLMYrjGsNbOzSv0brL/Xomw5pwXMtF2hciBWHlSMLEbSxGzcLsVSI6W+E89KOsgS+IE6uCeipa/9WYh2nzU/q+B3AlkxX8N7S+04V+xy2CP1HXB44Y6ww5r3QyIzD9UTJL+OwE9GIry1J0o=
ARC-Message-Signature:i=1; a=rsa-sha256; d=subspace.kernel.org;
	s=arc-20240116; t=1755155291; c=relaxed/simple;
	bh=iS67YfDTC/Ncbq053qWWDMLTEvwGULYZ49mkMlG5gWI=;
	h=MIME-Version:References:In-Reply-To:From:Date:Message-ID:Subject:
	 To:Cc:Content-Type; b=PTQgXpolKpLgq4aQJrVXValmsTs2TIZ0L5xTY4iSHBfd6e5I78z+jT2OzNIEcTnM/vUiim5z2plButLmo5uz3+h2Gjr6jaQAhTNy9MxY7xwoCd92IVnAehfBO5htQcYngXNxo6WNcVFH62brmWEQpM/pdx1f7scCaY/LqAwG6vM=
ARC-Authentication-Results:i=1; smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com; spf=pass smtp.mailfrom=gmail.com; dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.b=TBlxgoB9; arc=none smtp.client-ip=209.85.216.48
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.b="TBlxgoB9"
Received: by mail-pj1-f48.google.com with SMTP id 98e67ed59e1d1-32326e05b3eso506667a91.2
        for <criu@lists.linux.dev>; Thu, 14 Aug 2025 00:08:10 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20230601; t=1755155290; x=1755760090; darn=lists.linux.dev;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:from:to:cc:subject:date:message-id:reply-to;
        bh=iS67YfDTC/Ncbq053qWWDMLTEvwGULYZ49mkMlG5gWI=;
        b=TBlxgoB9x0Ay5rYY8VNeLtzqVLmAhe01RrI16MzkeLSZ5za72C2fgSjCvE2H3Y8ySR
         rxGY/7kvdP7i5RHtqpt7RMMwJix54UZ/CYAC8m9Iu9e/aNB0Dn39hNcwFRarCta5Hog7
         ts8fpoZ+7rYaUxfm4H2RBYdbbVjbewr0scQ4eyEwyCnfWBpM9m0HJog5SCuE3SF7Ijz+
         1bXqqSthOI1WejYsxGC3mHKLY8U7bGaEbR4Fz+loxhNBZb6vLtYU/CW7fs6VCeC1mHEW
         1byl/aUJk6qMjv/gVCW2LfEP1LvEwsDzAJN9ooJAfIPXKJeoP0r/sU7oehfiXZEiXBTb
         Vlhw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20230601; t=1755155290; x=1755760090;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to;
        bh=iS67YfDTC/Ncbq053qWWDMLTEvwGULYZ49mkMlG5gWI=;
        b=M2ufGYKm4XLerzN6cXYRqxu7g7m4Fvn13XsnJt1uEAlrpJzNQZD82VXmIJJn41vFBk
         RGCOc+jFcozs6jDaYjmrmBSUDQgEpSk0PXTy5b1Q72KbUIB2UazKx9rCJ2tFsug6bwl1
         FJ4yX8KV/lD+mbRakoC6YttLOKp8pCima8AY84mYkxBnTGAgAfeSJONdFX+K/yr/6adK
         xx3ZGz7+rHYx5bJgwGegkV4qLSfhtPe0EWiCXtqBDxfsVyK5bideUJjJm0TG43RmX1wr
         a2sXEhXpmjn1YbU9x8ocVQghdv0PIaRc8hvYjPGw22Y86bHnKkUwF4Vcb8XppNPEG6tZ
         vLWQ==
X-Forwarded-Encrypted: i=1; AJvYcCVApbnreusbGdvtMKakpjSmKWwbEVTTFrT6dLf5dSgNZoJbInj6M/TpNNZBf5w3AL5IKSRe@lists.linux.dev
X-Gm-Message-State: AOJu0YzkOFMKSq7k3ZPF7BsNnZUm6EPWWxcVyqUZZRkPQwXaFIXANHxR
	BTHWXKdoCHLA91hEKSE0INgs9dQ5v6ByP+VYWw8gNCd6D+AqiqmMM8d576O//bUjZ3mbFTNLIFc
	dO82iomxVXhAxrlnetxIbGDWZC3mw8Ew=
X-Gm-Gg: ASbGncubc6WUBu2MbmtYGJBk+A/V50xOPK+uYjPaGzYJglo+H/MzLg6UU+V3YXSvEv5
	jUxVYt+if+wgXp93DmjR6FJSwjIY4n+MblgxDogGa3qq8VX/lVcz6QXTTJ9PMBR7SB0OcV6Enro
	phE/T5+3M6lJof1vB0mztXhYTge923F8EbzVn0vt2CnOnJT05HkNpxnsuR4OikAzaKgmKdlmOPW
	ozwl3Rf5A==
X-Google-Smtp-Source: AGHT+IH2Zff/q6dgsi4JeGM7S5teBCpWLxN+arzrDUV01xHua6GL8EAVnGgyxeVmkD484kw8TNaV5y7g54oRgT5cpDs=
X-Received: by 2002:a17:90b:5303:b0:312:1c83:58e9 with SMTP id
 98e67ed59e1d1-3232795877emr2969933a91.5.1755155289619; Thu, 14 Aug 2025
 00:08:09 -0700 (PDT)
Precedence: bulk
X-Mailing-List: criu@lists.linux.dev
List-Id: <criu.lists.linux.dev>
List-Subscribe: <mailto:criu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:criu+unsubscribe@lists.linux.dev>
MIME-Version: 1.0
References: <CANaxB-xXgW1FEj6ydBT2=cudTbP=fX6x8S53zNkWcw1poL=L2A@mail.gmail.com>
 <20250724230052.GW2580412@ZenIV> <CANaxB-xbsOMkKqfaOJ0Za7-yP2N8axO=E1XS1KufnP78H1YzsA@mail.gmail.com>
 <20250726175310.GB222315@ZenIV> <CAEWA0a6jgj8vQhrijSJXUHBnCTtz0HEV66tmaVKPe83ng=3feQ@mail.gmail.com>
 <20250813185601.GJ222315@ZenIV> <aJzi506tGJb8CzA3@tycho.pizza>
 <20250813194145.GK222315@ZenIV> <CAE1zp77jmFD=rySJVLf6yU+JKZnUpjkBagC3qQHrxPotrccEbQ@mail.gmail.com>
In-Reply-To: <CAE1zp77jmFD=rySJVLf6yU+JKZnUpjkBagC3qQHrxPotrccEbQ@mail.gmail.com>
From: Pavel Tikhomirov <snorcht@gmail.com>
Date: Thu, 14 Aug 2025 15:07:58 +0800
X-Gm-Features: Ac12FXytQI0TTWn7tXeEn4aByngRSULqN5Q7Bfx1aLHhqOiFKI365i_TkokN5Yw
Message-ID: <CAE1zp77udiu5bB7+4G7ca=A+dsm_veZoPBM6ZceEnHAUBtgK3g@mail.gmail.com>
Subject: Re: do_change_type(): refuse to operate on unmounted/not ours mounts
To: Al Viro <viro@zeniv.linux.org.uk>
Cc: Tycho Andersen <tycho@tycho.pizza>, Andrei Vagin <avagin@google.com>, 
	Andrei Vagin <avagin@gmail.com>, Christian Brauner <brauner@kernel.org>, 
	linux-fsdevel <linux-fsdevel@vger.kernel.org>, LKML <linux-kernel@vger.kernel.org>, 
	criu@lists.linux.dev, Linux API <linux-api@vger.kernel.org>, 
	stable <stable@vger.kernel.org>
Content-Type: text/plain; charset="UTF-8"

> It should be enough to run a zdtm test-suit to check that change does
> not break something for CRIU (will do).

jfyi: checked 0cc53520e68 with patch "[PATCH] use uniform permission
checks for all mount propagation changes" (+ s/from/to/), there is no
problem on criu-zdtm mount related tests. I see some problems on
socket related tests on it, but it looks unrelated.
