Received: from mail-lf1-f46.google.com (mail-lf1-f46.google.com [209.85.167.46])
	(using TLSv1.2 with cipher ECDHE-RSA-AES128-GCM-SHA256 (128/128 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F95B15350B
	for <criu@lists.linux.dev>; Thu,  6 Feb 2025 03:28:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.client-ip=209.85.167.46
ARC-Seal:i=1; a=rsa-sha256; d=subspace.kernel.org; s=arc-20240116;
	t=1738812540; cv=none; b=qL/5juvXzjNURjVq+WJ9gjjxvOhIIMXCSFKGjqBp0hdXfOzYLZy09LvGKfU1EdIS9Bbx8hpKLHmstmdTE/slFlgzC7i9d42+s9dPMuwB/YE5ignuO83+HCnLJWfJvMI6o5e9ckpL5gBjoLDe+rDtM6xvqiQMDtgu0vN5+0HwVBM=
ARC-Message-Signature:i=1; a=rsa-sha256; d=subspace.kernel.org;
	s=arc-20240116; t=1738812540; c=relaxed/simple;
	bh=QsZFotQgKDOlLBKfwgaGZq0NXWyvU7kZDwZsaqECxxI=;
	h=MIME-Version:From:Date:Message-ID:Subject:To:Content-Type; b=nE31RcCydmBcXsmKFBqkn7F/LQqBLEGdBsAtErDnqm2qmVPoAaa0YKJ5UQ2Gf1p2OyBJVY2Gz3ao+li/85ClhD5jGuWe67cVHVPhUcc2luZpj8lWJRrn/05Tg1KDYJl1JEpoQY35yjkBp7Jt05ZHCcyAlawxbIw3+fsuH2bAwV8=
ARC-Authentication-Results:i=1; smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=contractor.linuxfoundation.org; spf=pass smtp.mailfrom=contractor.linuxfoundation.org; dkim=pass (2048-bit key) header.d=contractor.linuxfoundation.org header.i=@contractor.linuxfoundation.org header.b=gE8ZDgQV; arc=none smtp.client-ip=209.85.167.46
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=contractor.linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=contractor.linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=contractor.linuxfoundation.org header.i=@contractor.linuxfoundation.org header.b="gE8ZDgQV"
Received: by mail-lf1-f46.google.com with SMTP id 2adb3069b0e04-543cc81ddebso540431e87.1
        for <criu@lists.linux.dev>; Wed, 05 Feb 2025 19:28:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=contractor.linuxfoundation.org; s=google; t=1738812536; x=1739417336; darn=lists.linux.dev;
        h=to:subject:message-id:date:from:mime-version:from:to:cc:subject
         :date:message-id:reply-to;
        bh=/Onvocl7z9tTV39RCCW1Yld6Uw1oloVdWrBn7K39z6I=;
        b=gE8ZDgQVyhdK4vypqMIY8FP7C1rCc8K8mXKpO4uvIEXFLQ63jhlB5ZZxKbQXOG/aIh
         h1jE6qh6ff7FStEP5LhW3tzG+8jxFitfDO4zoew8m4rHXPtWAmSQRw3n67hk8YLeTGeP
         OUVAi368IFL+NhAmXM4cIP17sSAU5R3eZx1VlP+d8aHwRkZMG1VRibvq84CCQVzsqc/W
         t4dp9RfBxrolzQExtbAfw1AMA9N+BVK+vQVJWJkK8fi7jskMfT+jfvXIYeMnKGFeahex
         c71lkeXmEdT5y8uGT3rC/Y7gZBg6c1ZzbxzCV9JNat9YkolEHVE3na4seeGGaMCSY8YX
         pBHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20230601; t=1738812536; x=1739417336;
        h=to:subject:message-id:date:from:mime-version:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to;
        bh=/Onvocl7z9tTV39RCCW1Yld6Uw1oloVdWrBn7K39z6I=;
        b=R9YGdBw5DuTuujbDA4arMzVmLiAk9GNc69Nuv/U6yJzxEQ6JD/jqYysoi5+4bO+XpM
         hzRK4SLLmOEY8hHEk/brds7pQoEdX6Q3PKpv7goYrYlzvRMQFAN9icHWhzZ8y6igh6vM
         che3URuheXW2riA+67gLljaiEj9W1S57F3vgiRzWVaQJx9bGCyeqS6KOn/c/3OBb/OR2
         bsjBTUJ/W435jywM1pnrd58uDRc+wMS2KwJIqrqhf5Nxpy9Usc76C/WVGY62QJTSIbZq
         OKokrGoidzvufJP44JBONKbA/cz3kiNN0HcDQYGPO/8kurbtqMi4l0uYlyOzzx/UsBhT
         4nvQ==
X-Gm-Message-State: AOJu0YwkWysPinrw4R0FkPf9JxJmK5K46NRTYR8rvfNwbg/YqC47pFCW
	cO8JvS1UzTep9jNpx9RT95hKkUS3FDdW3y3pe1Y2a/1gVOijgGxUy+LqTEIU4clKe3pAGpf8Pjw
	vgf7iZWj45Mr6f3dPB3vlG0J5zod/2s/iD8mgLvCSByUOQSk5kHI=
X-Gm-Gg: ASbGncvVbR/bCdzpC56lCRAepb78PrbMF7b4slS7qvY/FpwVgtg5Z/JvlLoP0PXDWFF
	h1XOr4N05VuDZPFppOY7DgOKnrL6bzWgkFyMiKXpixhnW03AK5KHljtn2h1xlj5DZJ53/d43PoA
	==
X-Google-Smtp-Source: AGHT+IF2gosbZE9npP7lOTOWiLuD+ftbc6q+ZUfiX1s5hDxlxffX6JwDV+uAUwJcBLrIEmulp9myd479yV6PKIjoVTo=
X-Received: by 2002:a2e:808b:0:b0:307:deea:f57b with SMTP id
 38308e7fff4ca-307deeafa20mr395791fa.28.1738812536057; Wed, 05 Feb 2025
 19:28:56 -0800 (PST)
Precedence: bulk
X-Mailing-List: criu@lists.linux.dev
List-Id: <criu.lists.linux.dev>
List-Subscribe: <mailto:criu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:criu+unsubscribe@lists.linux.dev>
MIME-Version: 1.0
From: Shyam Kumar <skachukattu@contractor.linuxfoundation.org>
Date: Thu, 6 Feb 2025 08:58:44 +0530
X-Gm-Features: AWEUYZl3Ljw5_e6jEw6Uj_kQsQvWzuYt8uYccj0dE3c6psw7EoMM3mLPNI09v9Q
Message-ID: <CAH=dH99Y5v-_tyvbGMeyS_Bh=eRQNb9t6QyjfrmBj86zSLKDKQ@mail.gmail.com>
Subject: Test Mail
To: criu@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"

Hello:

 This is a test message to test successful delivery and start the
 archive for the list. Please ignore.

-- 
Regards
Shyam Kumar
The Linux Foundation Core Projects
