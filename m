Received: from mail-ot1-f50.google.com (mail-ot1-f50.google.com [209.85.210.50])
	(using TLSv1.2 with cipher ECDHE-RSA-AES128-GCM-SHA256 (128/128 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B34E318140
	for <criu@lists.linux.dev>; Thu, 18 Jun 2026 06:34:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; arc=pass smtp.client-ip=209.85.210.50
ARC-Seal:i=2; a=rsa-sha256; d=subspace.kernel.org; s=arc-20240116;
	t=1781764470; cv=pass; b=Wm5SOvuBy1T98Ujc9M4U2eb+eKSENkWU2IgyKGFAjY9oU1/3cY24z7iEX83O6QXbayklAQNoUMagalE97qmTzOBXKmOiE8n0GZff/g5cIEz2Qv8LzLjgbAr8w5qJF5fXK3gWVT664QL/MCX1Lb7Fwa8msfNz1yfyPqMENdnlxm8=
ARC-Message-Signature:i=2; a=rsa-sha256; d=subspace.kernel.org;
	s=arc-20240116; t=1781764470; c=relaxed/simple;
	bh=3Oo8NBVlLWLPAiABDvAMPw2Gh1H7ACmqAdcOnRERYcA=;
	h=MIME-Version:References:In-Reply-To:From:Date:Message-ID:Subject:
	 To:Cc:Content-Type; b=JcHxRixwyq857pr4H+sFTpNg2r5yFLBFQ3Nhr40Y4U7pNCia1uDWS1O+ls10TDafwuq+RaLB9gA6paKilSzxYlWnfcC5Ap24iAojoBPD3RICk5xvOXhgesQ3q2P0wAkRLhmUSyuAP5RZvMezTJZm1IByDrsKo2YHsgyFP1D3KD8=
ARC-Authentication-Results:i=2; smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com; spf=pass smtp.mailfrom=gmail.com; dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.b=kRXQ1PhT; arc=pass smtp.client-ip=209.85.210.50
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.b="kRXQ1PhT"
Received: by mail-ot1-f50.google.com with SMTP id 46e09a7af769-7e709dd1ab2so255972a34.1
        for <criu@lists.linux.dev>; Wed, 17 Jun 2026 23:34:29 -0700 (PDT)
ARC-Seal: i=1; a=rsa-sha256; t=1781764468; cv=none;
        d=google.com; s=arc-20240605;
        b=R06ZX5F2YCfN0aMBHFtNKMUj5aS98B2hik2A84tUyiFQPOawB495rMQbGbL2fkV/IH
         DugpvNkfdmx2VZ9H5uekh7VjKk88Bl/n2AfeB8pXZe5SSpyOvDz/d+A4ckZ9tBQGkfFR
         YCqmmaVj6CKojptd8oS2ykgaqUXA0iF6rXeXPA+oQ5uKsKzgL08vxFYhfE+FzPBa8kVd
         jqMFrhtR46H8CkrFE/K6zT7y0QKjbhXrmmbzfAAJzh0EKaWrmraODOfG5Zu5Jpcug13k
         9Ewsy/9MsS3DwN7UoQQiFFRjUMR0UnwC6uxEDtD1RlWz4ZGIW8k0YUS8AeNfQQZsi7Rb
         ZHRw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20240605;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=3Oo8NBVlLWLPAiABDvAMPw2Gh1H7ACmqAdcOnRERYcA=;
        fh=P7NTSnLRqQ4usx0lVwpUzfOiaSD5OdlpIwQztA7CcO4=;
        b=TolgKRsqClcRa0fBwW6+//n+zdRcAIih0dfQt9TLIE1WbeY9OSjzF+byW3ELDm1yRm
         fJ5EPBdEpkxTooTiHSv8lZtw/N7cj8OySN5v2tNUHZwLCogNsX0Z/HNi60AIwCzlwt3T
         9feDOpi/W+t+H+qxj26bAoXKQ8CGQBNfMW9di9B1Jf9qcKx7OhHHCUJyK4wccKTGdHnL
         MspZqBqUVJ5gTb1nm/1y4Oo9wu9sxcEyHnS9CgUYhEIFZEf3poYVLrCyfRQY36hplJ8W
         rQQ4ekcL/HEz90SvXBJ3TOa9jY/UNdw6isVqPdmpVfN7S0/D7X1z3LXpDLC/Z+4+Osvb
         2uyQ==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20251104; t=1781764468; x=1782369268; darn=lists.linux.dev;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:from:to:cc:subject:date
         :message-id:reply-to;
        bh=3Oo8NBVlLWLPAiABDvAMPw2Gh1H7ACmqAdcOnRERYcA=;
        b=kRXQ1PhTg1H707w6ZBJiJkUpTKC6+ayo72wyUrLb8IwMCp6nbOOt1ApZs0fOiYxeqz
         lAb3nLHtzGUSrF4WJ8DqZ77SdrMTDJ5KDeYcp9VgVlTnhCufdpTvoU+0O4SfXRiRoScx
         qRgY1s+lSwUu5sQXKC5qOjDx2rKO8zgR//7q6fnToPZTAaGnh+yKLGRfPlwH+eDY2hMp
         ZRbnWFaX3F3jVllU7dWiIm6bBSE25WsxufoB5YSZ04pRV9bL22cB8Xbni/lOSZcKvPb1
         coiUBRzBspYzhRfDZb5RSCEhJm+l6L+56Fkz79+WP2vHOq8WrvQn7DQOFeq3CDSUI8VC
         gKkg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20251104; t=1781764468; x=1782369268;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to;
        bh=3Oo8NBVlLWLPAiABDvAMPw2Gh1H7ACmqAdcOnRERYcA=;
        b=ernfvxh96y/HEzWGSv9MyAH8GZpgzVASa32QdX4HyC6PRrBetznsQkijmxlLwzjSwM
         oYLK3ZA6UBBViAMRwi4zdmcoKENqaTyjPTVFLkoce0qC06glSedDpRcz5EzJIFnbIg92
         yr/f0LRinw78+QPC57/qrfod5mX4TA2GeEYzAS2QQPbLBasASc89Z/izK4cEmAcBzXEa
         RYXktDoflTgl2CFNnT7LC7tzBFuNeKte56Q5Sh0UWMsayR2nOsObXDhOve9qRG7KwT9h
         BwYtFXz6lTJA+ey8yX/kqe2nkfi1Xdg8tT8fRgIOHhmWg60ly2a17dYu/Kba0bhRM2C/
         EK/g==
X-Forwarded-Encrypted: i=1; AFNElJ9NcmHHEFigozRkgypKSiF7pnbfmEEvNK5ENTClApEgHdntD51KBYkxHTmZms7zImNvPofi@lists.linux.dev
X-Gm-Message-State: AOJu0YxOWLo9VZdWJBt3E3AO/yC6fQ+jSGTz6f4nKhOuulpogtRqPjs6
	TvVxSiyONmHCyAB9PLGRlBEplWhpKYjT/xyRKOB5AE1pesGUewsgFaQlO9mkiWm/UTUumKxMt/R
	unceWMI6HIa6DSASjU1gStqnBSWVhH5c=
X-Gm-Gg: Acq92OGEONHuyacL75caX4870DpUF4EKqAlLVBSdYivgeFHXPaIXPh9QL52Tv8eidc5
	Ure/UAlv6CxonqptJ+RDt16BPiUuWI0t3obqLWpwGR2i/y+UiqZcx/pqdCAa7IkFwMsd70Sk+lX
	qIJykc/Im/UsFFpsG1gvWyaoRi1K81Aj9YJKjGIA6Ur8w+jijdrZa9C9lqaPlxGLIdY8Eb9pG6B
	6mylBQAN3UQnK2P1AtKP1V4wObymVOCTfF/jecwZ3metnmD8TxXAkh1aMxKSXLggu7BFE4=
X-Received: by 2002:a05:6830:6d50:b0:7dc:2f4f:17b4 with SMTP id
 46e09a7af769-7e90b3dd22emr6348498a34.21.1781764468073; Wed, 17 Jun 2026
 23:34:28 -0700 (PDT)
Precedence: bulk
X-Mailing-List: criu@lists.linux.dev
List-Id: <criu.lists.linux.dev>
List-Subscribe: <mailto:criu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:criu+unsubscribe@lists.linux.dev>
MIME-Version: 1.0
References: <20260531010107.1953702-1-safinaskar@gmail.com>
 <20260601-enthusiasmus-canceln-anlehnen-0e62317a9784@brauner>
 <CAHk-=wifX_rrDjRGnDnOqE-usptAukuXKrmuPuVDP5bOCBWzGQ@mail.gmail.com>
 <20260601173325.GH2636677@ZenIV> <83f05c55-efba-4bf5-abfe-d2ab0819e904@packett.cool>
 <CAJnrk1Y9egYizkx1H9K0cqxSYuB+7vLvQbV7Tf4C5eHFqnnC-A@mail.gmail.com>
 <20260617-attest-gewechselt-tragik-7ed473860051@brauner> <CANaxB-zK5q=Xw6UZTmeFtXsDZjUsPkFk=p485m-wtNTBnf4hgg@mail.gmail.com>
In-Reply-To: <CANaxB-zK5q=Xw6UZTmeFtXsDZjUsPkFk=p485m-wtNTBnf4hgg@mail.gmail.com>
From: Andrei Vagin <avagin@gmail.com>
Date: Wed, 17 Jun 2026 23:34:16 -0700
X-Gm-Features: AVVi8CdkTtlsRp3whjFCRdKN_CHwplubM07nLp2T3ItfxHiU3lLc-EI912kwpts
Message-ID: <CANaxB-xVCP5HSUNwphFrKPdW0Qh1pA33A6npac60WArkZMFt7w@mail.gmail.com>
Subject: Re: [PATCH 0/3] vmsplice: make vmsplice a trivial wrapper for preadv2/pwritev2
To: Christian Brauner <brauner@kernel.org>
Cc: Joanne Koong <joannelkoong@gmail.com>, Val Packett <val@packett.cool>, 
	Al Viro <viro@zeniv.linux.org.uk>, Linus Torvalds <torvalds@linux-foundation.org>, 
	Askar Safin <safinaskar@gmail.com>, linux-kernel@vger.kernel.org, linux-mm@kvack.org, 
	linux-api@vger.kernel.org, netdev@vger.kernel.org, 
	Matthew Wilcox <willy@infradead.org>, Jens Axboe <axboe@kernel.dk>, 
	Christoph Hellwig <hch@infradead.org>, David Howells <dhowells@redhat.com>, 
	Andrew Morton <akpm@linux-foundation.org>, David Hildenbrand <david@kernel.org>, 
	Pedro Falcato <pfalcato@suse.de>, Miklos Szeredi <miklos@szeredi.hu>, patches@lists.linux.dev, 
	linux-fsdevel@vger.kernel.org, Jan Kara <jack@suse.cz>, 
	Steven Rostedt <rostedt@goodmis.org>, fuse-devel <fuse-devel@lists.linux.dev>, 
	Bernd Schubert <bernd@bsbernd.com>, Aleksandr Mikhalitsyn <alexander@mihalicyn.com>, 
	"criu@lists.linux.dev" <criu@lists.linux.dev>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Jun 17, 2026 at 12:57=E2=80=AFPM Andrei Vagin <avagin@gmail.com> wr=
ote:
>
> On Wed, Jun 17, 2026 at 4:08=E2=80=AFAM Christian Brauner <brauner@kernel=
.org> wrote:
> >
> > > After this patch, step b) is a straight copy which means step d)'s
> > > fixup doesn't modify what's in the pipe. This could be fixed up in
> > > libfuse to not depend on modify-after-vmsplice, but I don't think thi=
s
> > > helps for applications using already-released libfuse versions. I
> > > think this patch needs to be reverted.
> >
> > Note, nothing was merged. I deliberately kept in -next though for a lon=
g
> > time to see how quickly we'd see regressions.
>
> The bait worked. CRIU wins a prize in this lottery.
>
> The CRIU fifo test fails with this change. The problem is that vmsplice
> with SPLICE_F_NONBLOCK to a fifo file descriptor fails with -EOPNOTSUPP.

Actually, this change introduces a performance and functional
regression for CRIU.

Here is a brief overview of how CRIU currently dumps memory pages:

CRIU injects a parasite code blob into the target process's address
space. The parasite invokes vmsplice() with the SPLICE_F_GIFT flag to
pin physical pages directly inside a pipe without copying them. The main
CRIU process then takes over from outside the target context, calling
splice() on the other end of the pipe to stream the data directly into
checkpoint image files or a remote network socket.

I ran a simple test that creates an anonymous mapping and touches every
page within it:
Without this patch, CRIU takes 9 seconds to dump the test process.
With this patch, It takes 18 seconds...

Plus, it obviously introduces some memory overhead.

If these changes are merged, we will need to completely rework the
memory dumping mechanism in CRIU. Using vmsplice() in this proposed form
no longer makes any sense for our architecture...

Thanks,
Andrei
