Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3AF228F514
	for <criu@lists.linux.dev>; Tue, 13 May 2025 13:25:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.client-ip=170.10.129.124
ARC-Seal:i=1; a=rsa-sha256; d=subspace.kernel.org; s=arc-20240116;
	t=1747142706; cv=none; b=ZtidagCi5RDJDPDD9HHebd7Bo9h8tGXgHhY9Sxv5L8/gNnf+dWCOsKj1ppZnuyZuZCizXJQQ5qtm/p9rO+xkewUyUikGn5LU8+xAjjF5QvIpjbijFzI0gApKkoE2xX0HqeOUfigfyzHpAFD2eY51YpYSHyw4Jzrz0YcLYSLd0pc=
ARC-Message-Signature:i=1; a=rsa-sha256; d=subspace.kernel.org;
	s=arc-20240116; t=1747142706; c=relaxed/simple;
	bh=m5uno+yxRRDHdSCLAJYC1ZT684UV9Hvs+LIKYsGOu3k=;
	h=Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 In-Reply-To:Content-Type:Content-Disposition; b=bUeD8zgcJGzxjlXIj7na9zPu7zcdCYlnKK1P+7n4t4AGV9A1omYyI2MjGV2j9UYLrV8k9HeeUriJ6Ar9C13+Dsrgtf/yJ9I+U1htZzegJkXFh8G7oxlkuPrtSN1VDBpe4X53gOv0J/kgrBt3F6CyGu0ZnmreHKaSjmlau6Xp1ZA=
ARC-Authentication-Results:i=1; smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com; spf=pass smtp.mailfrom=redhat.com; dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.b=K9WJ1sbj; arc=none smtp.client-ip=170.10.129.124
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.b="K9WJ1sbj"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1747142703;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=PTe0m87d/2KukxI6xkyBh21UpdqYlxgWz+zdwIYaRG4=;
	b=K9WJ1sbj9Wv/EVL9kvDFlfTjyMoR0uthckIh4Ty3K9MeWfib73cWNFr11bx4pFO/FD6KGS
	bti3Gw9zwghAgpZaHO2TEZgR7DuqZkDkFh+uXkKRl9yJkdJj3JggIm76sXNNZjr/2UtWLP
	aMnCo9Rj+nkax+DjYVO4iHSFz2bPfV4=
Received: from mail-qv1-f69.google.com (mail-qv1-f69.google.com
 [209.85.219.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-145-ESbHkyYDMd27AeW0XyWcDQ-1; Tue, 13 May 2025 09:25:02 -0400
X-MC-Unique: ESbHkyYDMd27AeW0XyWcDQ-1
X-Mimecast-MFC-AGG-ID: ESbHkyYDMd27AeW0XyWcDQ_1747142701
Received: by mail-qv1-f69.google.com with SMTP id 6a1803df08f44-6f5c9e18c32so136163686d6.3
        for <criu@lists.linux.dev>; Tue, 13 May 2025 06:25:02 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20230601; t=1747142701; x=1747747501;
        h=in-reply-to:content-disposition:mime-version:references:message-id
         :subject:cc:to:from:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to;
        bh=PTe0m87d/2KukxI6xkyBh21UpdqYlxgWz+zdwIYaRG4=;
        b=iZ9qQep6B5Qcw0igJ5l/XmbaZC5CMHxPbtOR/xGAIR6w6YoKj0UXFtvkpGEFpze56X
         /mGt0yW9IB5DEnBqwaY3BaKuLKzjCxhiTZ9jtcfDoslLGevHNhDvcsIAchEJuuhsQNxc
         2AamMaf5Uq4j7tH5P7hErIrCI2HWCEaLWKFgjNdQIwYCkUAltbzdRedsH96LwF0dafCC
         42SlNdTg7MJJ/gs3MWMdTOo0k/Hqotsy7asIspQO6e8RRbPg94K9eFxzTgF2YCHxY78D
         YyDEqBXGSgw4IrNdFc/BOV54nlAyxcg6qCTY9buncM6jtEAPIkvWsnen5xg/mqnylgx/
         PAAg==
X-Forwarded-Encrypted: i=1; AJvYcCX83/4olk0QZ4G/4ykwVc0/AbE+Ie3IEa8U6MfkcRCwTawc34HILRrigmEgy7gUUSUVc/3h@lists.linux.dev
X-Gm-Message-State: AOJu0YxrRAQI+i8cCh2NlJJ2q6dHF5sx4n1gkSQS8EMG/ax4oH7w5B/9
	eHnppF54DjGnuZoVJOJTxaf0KNosTNNF6lJrsUBuhPTlgtG89eGsbY52819wElNYxglJzlX9XWl
	tnxZQfP+KIkG0vj4L4piPMx1ocuhysqpDCRvtsNzPFi4VGco9Ztc=
X-Gm-Gg: ASbGncvdyutRVmXg2TQqJNRwNK83Fz0F97UIGqdxwcJ+oR0EPKmbcSRqCQCz17Oz3qY
	fm8QCyfV3wbyfXEh7oqk5E0TTkgiREVJ4rUK2PEBd8Z9YUpCnph7v7RFMx5ldyn36pgpRMEPhyd
	U60byg4FhjSHT4hqVPEmTryWdmEz5KZCaomUExxQ5hxgqSSextODg6OpPZcct7WurZLpb1z73Kk
	VU/X2F9tJpu5pM0z+r2C9UJc3uIv+oZqKHHhz0KLeG8wZfUdz/ekRqyQIWyE3yT4Qjp0L3CYsQE
	Dfk=
X-Received: by 2002:a05:6214:5197:b0:6e4:4331:aae0 with SMTP id 6a1803df08f44-6f6e47bc67amr236648256d6.1.1747142701451;
        Tue, 13 May 2025 06:25:01 -0700 (PDT)
X-Google-Smtp-Source: AGHT+IGWSwUOUh7vlm/ltHVRqMb5l8+jKcoxi+lnHiIKQ34OJ3QJBNItngQ2T8pL8akuEcm6Y1CpyQ==
X-Received: by 2002:a05:6214:5197:b0:6e4:4331:aae0 with SMTP id 6a1803df08f44-6f6e47bc67amr236648066d6.1.1747142701124;
        Tue, 13 May 2025 06:25:01 -0700 (PDT)
Received: from x1.local ([85.131.185.92])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-6f6e3a0c668sm67122246d6.68.2025.05.13.06.25.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 13 May 2025 06:25:00 -0700 (PDT)
Date: Tue, 13 May 2025 09:24:58 -0400
From: Peter Xu <peterx@redhat.com>
To: Kyle Huey <me@kylehuey.com>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	open list <linux-kernel@vger.kernel.org>, linux-mm@kvack.org,
	criu@lists.linux.dev, Robert O'Callahan <robert@ocallahan.org>,
	Axel Rasmussen <axelrasmussen@google.com>,
	Mike Rapoport <rppt@kernel.org>,
	Andrea Arcangeli <aarcange@redhat.com>
Subject: Re: Suppress pte soft-dirty bit with UFFDIO_COPY?
Message-ID: <aCNIKm5OJ2h12z2j@x1.local>
References: <CAP045Ap3e6x52TvB8WyBHBjJ8HYtAmnKnGgj_fog3P+F5igP-A@mail.gmail.com>
 <aBkaDN7N_6qDGdIz@x1.local>
 <CAP045ArAVtR6_Y-WWcqpB54Z+fwNYSWSyrTZKjctocwA0sK5eg@mail.gmail.com>
 <CAP045AoWZQZvLR8B0h09XL=cS2aD3yDwtthdeZ64JWEOPkZ_=w@mail.gmail.com>
 <aCIZqV6mEQZftFvA@x1.local>
 <CAP045Ao-onmzcVSic+4D+aDc_M9HTF7UK3NAdC5BcZvDmN370g@mail.gmail.com>
Precedence: bulk
X-Mailing-List: criu@lists.linux.dev
List-Id: <criu.lists.linux.dev>
List-Subscribe: <mailto:criu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:criu+unsubscribe@lists.linux.dev>
MIME-Version: 1.0
In-Reply-To: <CAP045Ao-onmzcVSic+4D+aDc_M9HTF7UK3NAdC5BcZvDmN370g@mail.gmail.com>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: fowuYeJSiF-r2x8i6kXknZmVGhgqvUE4twwyavOo4yU_1747142701
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline

On Mon, May 12, 2025 at 10:16:12AM -0700, Kyle Huey wrote:
> Personally I don't think it's a real issue to have to create a
> sacrificial fd once at process initialization to see what features are
> available. I wouldn't have even said anything if the man page hadn't
> explicitly told me there was another way.

Yes, that's indeed the part that could be confusing and needs fixing.  Just
to keep a record (I have you copied), I sent the man-pages changes here:

https://lore.kernel.org/r/20250512171922.356408-1-peterx@redhat.com

We can stick with the sacrificial fd until there's a solid clue showing
that we should introduce a new way to probe.

Thanks,

-- 
Peter Xu

