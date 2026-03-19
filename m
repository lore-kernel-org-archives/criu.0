Received: from mail-pj1-f50.google.com (mail-pj1-f50.google.com [209.85.216.50])
	(using TLSv1.2 with cipher ECDHE-RSA-AES128-GCM-SHA256 (128/128 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFAB035A3A4
	for <criu@lists.linux.dev>; Thu, 19 Mar 2026 19:03:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; arc=pass smtp.client-ip=209.85.216.50
ARC-Seal:i=2; a=rsa-sha256; d=subspace.kernel.org; s=arc-20240116;
	t=1773947011; cv=pass; b=HuuIvWyqKMQov3Spwm+9aMW+ACOQWj5rcfQLULU1iwV6m0aP3vptHCEoX0TVV0zyHQZpth007VydX9AHybJMRWAYAxCDk1i1Zj3Q9zlozLqiAp9+HCXIVjm46eqbl9HXhBHEOK6JwQ5jhD7YQVIhrM14Rp4SfOpR2Mb0IwU2y1Q=
ARC-Message-Signature:i=2; a=rsa-sha256; d=subspace.kernel.org;
	s=arc-20240116; t=1773947011; c=relaxed/simple;
	bh=6CqJWKtm0pvqsahBEUwyzBlqEVPNxKMwW0k3SP28pRU=;
	h=MIME-Version:From:Date:Message-ID:Subject:To:Content-Type; b=pm+gfgr80dlH0zYjLhWJ16X2PTZe4wO7pCibGoHzVggZfvQKGBk6u/ZPAr6mF8w2FxnM9MqEnIsjrYRmHBxaePAtg8gX7ym2e1RXhLrNk/UE9YzNuq+k289nMUY2xJ7ZO7Xtbni+oJi+1OnwYctmUUsIskDealPXYGYetmRHVQ4=
ARC-Authentication-Results:i=2; smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com; spf=pass smtp.mailfrom=gmail.com; dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.b=HLMjX7cm; arc=pass smtp.client-ip=209.85.216.50
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.b="HLMjX7cm"
Received: by mail-pj1-f50.google.com with SMTP id 98e67ed59e1d1-35a1cc6e478so908415a91.0
        for <criu@lists.linux.dev>; Thu, 19 Mar 2026 12:03:25 -0700 (PDT)
ARC-Seal: i=1; a=rsa-sha256; t=1773947004; cv=none;
        d=google.com; s=arc-20240605;
        b=avER6OC/9F1j54I4A69/Fin4A8y3AO3obP8mFpDVh3OsyI6guH/02SgG/Nn6cUo/Kb
         W45oFe+B1PuMcI3X4ZYwIQhSBk007TM8kB2ECdw36x4L0XHDK7OvNgIDjejHZ9TAOucu
         DM5tACJ59IiM9ghijfjOkafZOsmKEeDKtqeuqRgEH1ycSdnxHgKkKSasz9wtGy4f9c3j
         buJZVyygQ6uAn4gb5aAmOwB9QB7eOhJz5Iraxs43NzPwsFUvgayvF0ReE1JczaLmKWMg
         7FYh+JH1SQk1nuYVrVFKeI4NO6aCHoDqRoOM3523zOLhvS8xky7+KUB/7CU/XiWdJJmy
         CRyw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20240605;
        h=to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=6CqJWKtm0pvqsahBEUwyzBlqEVPNxKMwW0k3SP28pRU=;
        fh=7ikekvsLWv0ypxjxODngFW0noBKPHONXSym+5upCKss=;
        b=C5nOzo/FaSCmqTZs/7bW6WSm3LCwwHR8rT2VBpOaG+JCi9larX+SMjnjXKpsdvUJqa
         vg7lMXHLHRs1BVT4tifFFumymyvVh/klYA+sUuZkCBMOE9dek1I03pd5hz2/v5VvyJzy
         3qcwuz11cdhcTrCzn+vlRFMX+OtvWmsvzcANOaKnFd+vH/LJhflBZwINbSLhyRargZ66
         ozP612lY9G1MvQyUyWImqBQypE22eB0lxl9S+zMx4A1Tv02jJl7V6q+NcJjVIcqmk7+F
         EuSyK/5BS3o3kUqrIzezbSBiZ+TrOgD3qVoQqPdTLeL/URN/E3cX7MRGVf5ZlPiXh760
         WRZA==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20230601; t=1773947004; x=1774551804; darn=lists.linux.dev;
        h=to:subject:message-id:date:from:mime-version:from:to:cc:subject
         :date:message-id:reply-to;
        bh=6CqJWKtm0pvqsahBEUwyzBlqEVPNxKMwW0k3SP28pRU=;
        b=HLMjX7cmZ4ODbUNRq0RDe4opVHJeyEfgKy7yolIqpFCU96gQTEcPqrylDc06Fi1fNo
         IZhuyLybf+du3U0iIutPTAWNuRuHfv/b1vUizdKhlUcjZD5RuiSKrFddF4ywYIkqg/Rd
         psBZVWbD4odF3JEqytCpV8SnkMKNjbIV8Eo+W6Vt0d+j6cF7VdDJGyudffOx/a8uXExO
         xyzKcUf4nA27E80DhcUTnJ4uez2xCGwXENb4ma2WfvE6H+9jCpntt8Pggawe2Xkmcqy1
         ekTEgXfB8pW2A5HD98Frgt96CvpuGediDPqKyIZdECxQt5KiJuXb/ogbQEDwRVhOq7J3
         Kp2A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20251104; t=1773947004; x=1774551804;
        h=to:subject:message-id:date:from:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
        bh=6CqJWKtm0pvqsahBEUwyzBlqEVPNxKMwW0k3SP28pRU=;
        b=glRkH24nAHGRW3MjxUDeMrYnhb2PJtjbBFN2psuY3mhqM60fPQZFDWjivBc30H+q66
         8pgNL7BiOH1IlZEc2LwqqC/Yt+C2YQakhRznOVfKdPlQyUut8PWV1aj+9wVaOt3dAje5
         0u7/h4sOAEY6jBvTkSUT3kQ+9e3xBopSaKqRFzQIwFySw4RGDtPFab+E6fndFFxG6jEi
         poAFZAOK4gn6rtT6ROIhMYrOCUZEyfUcTnDD/DQE56knvW6OoW6py6poE/0Q8hXeANSz
         uL2YNzwYLZLHTJBMyyDTqTy5w9yMLIUZ17mwwmcVlNKlkdREVm8KCTlUOsX7E8na7U/D
         M8MA==
X-Gm-Message-State: AOJu0YzsZS4kWwB7vzRCS5+NwIt4klN2YbTgzi4u75EmRHXIAlzdCaFj
	OQhmFNU89qwWfAC0ExRnh5nvtLSO2t+P3cytEQnSpE4UMc7inYI2D9oXWubjLgGjpmXPZPVraZ4
	zG7Xa2uSEse0RUpapRPiwD8mV+w+fwJkZ0g2CEKo=
X-Gm-Gg: ATEYQzxAi21PegH/yyaIdIEcdG5RUMXcRv0HDiHsFvtluQKoxk8pBd+hldeqH8ikApb
	qKDcp/PJuh5CmEHMn8MoKpDVYxu/gwcfhSnESnEp/dyvzTnVOSP1ODOZzm2SJclPOTTyUhagqlk
	xmI4RxGy7Sr1r+uZD8sNmfWDEr71uPGn776+ifgCcj74fq+I7jQjScGQ+IwnYQ164gII4Qc8qEm
	NOjpNFIPfQbyIjfWuUYOX0JDyesYlqflGcAj6SUTNl+3rGImdfcTdNDjtX/EVK2Ktq4RCrlCqct
	CUmWkVsBkMkVNXlxiU8=
X-Received: by 2002:a17:90b:1d0c:b0:35a:24f3:2c8e with SMTP id
 98e67ed59e1d1-35bd2bd8941mr221688a91.9.1773947004461; Thu, 19 Mar 2026
 12:03:24 -0700 (PDT)
Precedence: bulk
X-Mailing-List: criu@lists.linux.dev
List-Id: <criu.lists.linux.dev>
List-Subscribe: <mailto:criu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:criu+unsubscribe@lists.linux.dev>
MIME-Version: 1.0
From: Murat Toprak <murattoprak2004@gmail.com>
Date: Thu, 19 Mar 2026 22:03:12 +0300
X-Gm-Features: AaiRm52AAXZ-K1OeyVwdAB-NdNY5-iK4gmr-tf01SgVIobcQYDO-Aoenf6kFnO8
Message-ID: <CAM20OacsUrSQ9zHi7Y8gG4R=12gKwqGy4PRWEnViA0dN9Y8LMA@mail.gmail.com>
Subject: [GSoC 2026] Optimize COW Memory Dumping Proposal
To: criu@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"

Hi,

Following up on my previous chat with Andrei, I have just submitted my
draft proposal for the Optimize COW Memory Dumping project on the
official website.

I would really appreciate any feedback or thoughts you might have.

I think that project mentors can see proposals, but if you cannot see
please let me know.

Best Regards,
Murat
