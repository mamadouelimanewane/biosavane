-- Bio-savane : structure complète de la base (tables, types, index), sans aucune donnée.
-- Appliquée automatiquement par scripts/db-migrate.mjs quand la base est vide (premier déploiement).


CREATE TYPE public."ApplicationStatus" AS ENUM (
    'NOUVELLE',
    'ACCEPTEE',
    'REFUSEE'
);

CREATE TYPE public."CouponType" AS ENUM (
    'POURCENTAGE',
    'MONTANT_FIXE'
);

CREATE TYPE public."DeliveryMode" AS ENUM (
    'RETRAIT_CONSULTANT',
    'LIVRAISON_JAMAAL'
);

CREATE TYPE public."GoodsCreditStatus" AS ENUM (
    'EN_COURS',
    'SOLDE',
    'ANNULE'
);

CREATE TYPE public."OrderStatus" AS ENUM (
    'NON_PAYEE',
    'EN_ATTENTE',
    'CONFIRMEE',
    'EXPEDIEE',
    'LIVREE',
    'ANNULEE'
);

CREATE TYPE public."PaymentMethod" AS ENUM (
    'A_LA_LIVRAISON',
    'WAVE',
    'ORANGE_MONEY',
    'STRIPE',
    'WALLET'
);

CREATE TYPE public."PaymentStatus" AS ENUM (
    'EN_ATTENTE',
    'PAYE',
    'ECHOUE'
);

CREATE TYPE public."ReturnStatus" AS ENUM (
    'EN_ATTENTE',
    'APPROUVE',
    'REMBOURSE',
    'REJETE'
);

CREATE TYPE public."Role" AS ENUM (
    'ADMIN',
    'CONSULTANT',
    'LIVREUR',
    'CLIENT'
);

CREATE TABLE public."AbandonedCart" (
    id text NOT NULL,
    phone text NOT NULL,
    name text,
    items jsonb NOT NULL,
    total integer NOT NULL,
    "consultantId" text,
    "createdAt" timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    "updatedAt" timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    "remindedAt" timestamp(3) without time zone,
    "orderedAt" timestamp(3) without time zone
);

CREATE TABLE public."AccessProfile" (
    id text NOT NULL,
    name text NOT NULL,
    description text,
    permissions jsonb DEFAULT '{}'::jsonb NOT NULL,
    "createdAt" timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    "updatedAt" timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL
);

CREATE TABLE public."AccountingPeriod" (
    month text NOT NULL,
    "closedAt" timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    "closedBy" text,
    snapshot jsonb NOT NULL,
    note text
);

CREATE TABLE public."ActivityLog" (
    id text NOT NULL,
    "userId" text,
    "userName" text NOT NULL,
    action text NOT NULL,
    entity text NOT NULL,
    "entityId" text,
    "createdAt" timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL
);

CREATE TABLE public."AnalyticsEvent" (
    id text NOT NULL,
    name text NOT NULL,
    path text,
    "productId" text,
    "orderId" text,
    meta jsonb,
    "sessionId" text,
    "createdAt" timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    "consultantId" text,
    source text
);

CREATE TABLE public."Announcement" (
    id text NOT NULL,
    title text NOT NULL,
    body text NOT NULL,
    pinned boolean DEFAULT false NOT NULL,
    "createdAt" timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    "consultantIds" text[] DEFAULT '{}'::text[] NOT NULL,
    personalized jsonb,
    kind text,
    "statsDays" integer
);

CREATE TABLE public."AutomationSent" (
    key text NOT NULL,
    "createdAt" timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL
);

CREATE TABLE public."BlogPost" (
    id text NOT NULL,
    slug text NOT NULL,
    title text NOT NULL,
    excerpt text NOT NULL,
    content text[],
    published boolean DEFAULT true NOT NULL,
    date timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL
);

CREATE TABLE public."BotBan" (
    key text NOT NULL,
    ip text NOT NULL,
    "userAgent" text,
    reason text NOT NULL,
    path text,
    hits integer DEFAULT 1 NOT NULL,
    until timestamp(3) without time zone NOT NULL,
    "createdAt" timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    "updatedAt" timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL
);

CREATE TABLE public."BotBlockStat" (
    day text NOT NULL,
    reason text NOT NULL,
    count integer DEFAULT 0 NOT NULL
);

CREATE TABLE public."Budget" (
    id text NOT NULL,
    month text NOT NULL,
    account text NOT NULL,
    amount integer NOT NULL
);

CREATE TABLE public."CashCount" (
    id text NOT NULL,
    account text NOT NULL,
    date timestamp(3) without time zone NOT NULL,
    counted integer NOT NULL,
    theoretical integer NOT NULL,
    note text,
    "createdBy" text,
    "createdAt" timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL
);

CREATE TABLE public."Category" (
    id text NOT NULL,
    slug text NOT NULL,
    label text NOT NULL,
    "navLabel" text NOT NULL,
    description text NOT NULL,
    accent text DEFAULT 'navy'::text NOT NULL,
    "position" integer DEFAULT 0 NOT NULL,
    "createdAt" timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL
);

CREATE TABLE public."Challenge" (
    id text NOT NULL,
    title text NOT NULL,
    description text DEFAULT ''::text NOT NULL,
    metric text NOT NULL,
    target integer NOT NULL,
    bonus integer NOT NULL,
    "startsAt" timestamp(3) without time zone NOT NULL,
    "endsAt" timestamp(3) without time zone NOT NULL,
    active boolean DEFAULT true NOT NULL,
    "awardedAt" timestamp(3) without time zone,
    "createdAt" timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL
);

CREATE TABLE public."ChoganPriceChange" (
    id text NOT NULL,
    "productId" text NOT NULL,
    name text NOT NULL,
    "oldPublic" integer,
    "newPublic" integer NOT NULL,
    "detectedAt" timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    seen boolean DEFAULT false NOT NULL
);

CREATE TABLE public."CommissionEntry" (
    id text NOT NULL,
    "consultantId" text NOT NULL,
    "orderId" text NOT NULL,
    level text NOT NULL,
    rate double precision NOT NULL,
    base integer NOT NULL,
    amount integer NOT NULL,
    status text DEFAULT 'A_VERSER'::text NOT NULL,
    "payoutId" text,
    "createdAt" timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL
);

CREATE TABLE public."CommissionPayment" (
    id text NOT NULL,
    "consultantId" text NOT NULL,
    amount integer NOT NULL,
    "periodLabel" text NOT NULL,
    note text,
    "paidAt" timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL
);

CREATE TABLE public."Consultant" (
    id text NOT NULL,
    name text NOT NULL,
    city text NOT NULL,
    whatsapp text NOT NULL,
    active boolean DEFAULT true NOT NULL,
    "createdAt" timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    email text,
    "sponsorId" text,
    "walletProvider" text,
    "walletNumber" text,
    "deliveryAddress" text,
    "deliveryLat" double precision,
    "deliveryLng" double precision,
    rank text,
    "walletHolderName" text,
    address text,
    "idType" text,
    "idNumber" text,
    "autoRelances" boolean DEFAULT true NOT NULL,
    "kitMatin" boolean DEFAULT true NOT NULL,
    "shopPhoto" text,
    "shopBio" text,
    favorites text[] DEFAULT '{}'::text[] NOT NULL,
    "titleForm" text,
    "specialTermsId" text,
    "shopTheme" text DEFAULT 'maison'::text,
    "shopTagline" text,
    "shopAccent" integer DEFAULT 0 NOT NULL,
    "shopHero" text DEFAULT 'portrait'::text NOT NULL,
    "shopTypo" text DEFAULT 'theme'::text NOT NULL,
    "shopHidden" text[] DEFAULT ARRAY[]::text[] NOT NULL,
    "shopLogo" text,
    "shopMedia" text[] DEFAULT ARRAY[]::text[] NOT NULL,
    "shopName" text,
    "archivedAt" timestamp(3) without time zone
);

CREATE TABLE public."ConsultantApplication" (
    id text NOT NULL,
    name text NOT NULL,
    email text NOT NULL,
    phone text NOT NULL,
    city text NOT NULL,
    country text DEFAULT 'Sénégal'::text NOT NULL,
    experience text,
    motivation text,
    "sponsorCode" text,
    status public."ApplicationStatus" DEFAULT 'NOUVELLE'::public."ApplicationStatus" NOT NULL,
    "adminNote" text,
    "consultantId" text,
    "createdAt" timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    "processedAt" timestamp(3) without time zone,
    address text,
    "idType" text,
    "idNumber" text,
    "idFront" bytea,
    "idBack" bytea,
    "idMime" text,
    "sponsorAuto" boolean DEFAULT false NOT NULL
);

CREATE TABLE public."ConsultantPiece" (
    "consultantId" text NOT NULL,
    front bytea,
    back bytea,
    mime text,
    "updatedAt" timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL
);

CREATE TABLE public."ContactMessage" (
    id text NOT NULL,
    name text NOT NULL,
    email text NOT NULL,
    message text NOT NULL,
    read boolean DEFAULT false NOT NULL,
    "createdAt" timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL
);

CREATE TABLE public."Coupon" (
    id text NOT NULL,
    code text NOT NULL,
    type public."CouponType" NOT NULL,
    value integer NOT NULL,
    active boolean DEFAULT true NOT NULL,
    "expiresAt" timestamp(3) without time zone,
    "usageLimit" integer,
    "usedCount" integer DEFAULT 0 NOT NULL,
    "createdAt" timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    audience text DEFAULT 'TOUS_CLIENTS'::text NOT NULL,
    "targetName" text,
    "targetPhone" text,
    "targetConsultantId" text,
    note text
);

CREATE TABLE public."Customer" (
    id text NOT NULL,
    name text NOT NULL,
    phone text NOT NULL,
    email text,
    address text,
    notes text,
    "createdAt" timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    "updatedAt" timestamp(3) without time zone NOT NULL,
    "loyaltyPoints" integer DEFAULT 0 NOT NULL,
    "consultantId" text,
    "whatsappOptOut" boolean DEFAULT false NOT NULL,
    birthday text,
    "scentProfile" jsonb,
    "avoirCode" text
);

CREATE TABLE public."DeliveryEvent" (
    id text NOT NULL,
    "orderId" text NOT NULL,
    "livreurId" text,
    status text NOT NULL,
    lat double precision,
    lng double precision,
    note text,
    "createdAt" timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL
);

CREATE TABLE public."DeliveryZone" (
    id text NOT NULL,
    name text NOT NULL,
    fee integer NOT NULL,
    active boolean DEFAULT true NOT NULL
);

CREATE TABLE public."Expense" (
    id text NOT NULL,
    label text NOT NULL,
    amount integer NOT NULL,
    category text NOT NULL,
    date timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    "createdAt" timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    "vatAmount" integer DEFAULT 0 NOT NULL,
    account text,
    channel text DEFAULT 'CAISSE'::text NOT NULL,
    supplier text,
    reference text,
    note text,
    paid boolean DEFAULT true NOT NULL,
    "paidAt" timestamp(3) without time zone,
    "dueDate" timestamp(3) without time zone,
    receipt bytea,
    "receiptMime" text,
    "receiptName" text,
    "createdBy" text,
    "updatedAt" timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL
);

CREATE TABLE public."FastStartBonus" (
    id text NOT NULL,
    "sponsorId" text NOT NULL,
    "sponsoreeId" text NOT NULL,
    amount integer DEFAULT 15000 NOT NULL,
    "awardedAt" timestamp(3) without time zone,
    status text DEFAULT 'PENDING'::text NOT NULL,
    "createdAt" timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL
);

CREATE TABLE public."FraudFlag" (
    id text NOT NULL,
    key text NOT NULL,
    kind text NOT NULL,
    "consultantId" text NOT NULL,
    "orderId" text,
    details text NOT NULL,
    score integer DEFAULT 1 NOT NULL,
    status text DEFAULT 'OUVERT'::text NOT NULL,
    "resolvedAt" timestamp(3) without time zone,
    "resolvedBy" text,
    "createdAt" timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL
);

CREATE TABLE public."GeocodeCache" (
    query text NOT NULL,
    lat double precision,
    lng double precision,
    label text,
    source text,
    "createdAt" timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL
);

CREATE TABLE public."GiftCard" (
    id text NOT NULL,
    code text NOT NULL,
    amount integer NOT NULL,
    balance integer DEFAULT 0 NOT NULL,
    status text DEFAULT 'EN_ATTENTE'::text NOT NULL,
    "buyerName" text NOT NULL,
    "buyerPhone" text,
    "buyerEmail" text,
    "recipientName" text NOT NULL,
    "recipientPhone" text NOT NULL,
    occasion text,
    message text,
    "voiceUrl" text,
    "consultantId" text,
    "paymentMethod" text,
    "paymentRef" text,
    "paidAt" timestamp(3) without time zone,
    "sentAt" timestamp(3) without time zone,
    "expiresAt" timestamp(3) without time zone,
    "createdAt" timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    "updatedAt" timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL
);

CREATE TABLE public."GoodsCredit" (
    id text NOT NULL,
    reference text NOT NULL,
    "consultantId" text NOT NULL,
    amount integer NOT NULL,
    balance integer NOT NULL,
    repaid integer DEFAULT 0 NOT NULL,
    status public."GoodsCreditStatus" DEFAULT 'EN_COURS'::public."GoodsCreditStatus" NOT NULL,
    items jsonb DEFAULT '[]'::jsonb NOT NULL,
    "dueDate" timestamp(3) without time zone,
    notes text,
    "createdById" text,
    "createdAt" timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    "updatedAt" timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    "closedAt" timestamp(3) without time zone
);

CREATE TABLE public."GoodsCreditDeduction" (
    id text NOT NULL,
    "creditId" text NOT NULL,
    kind text NOT NULL,
    "orderId" text,
    amount integer NOT NULL,
    "balanceBefore" integer NOT NULL,
    "balanceAfter" integer NOT NULL,
    note text,
    "createdById" text,
    "createdAt" timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL
);

CREATE TABLE public."GroupDeal" (
    id text NOT NULL,
    title text NOT NULL,
    description text DEFAULT ''::text NOT NULL,
    "productId" text NOT NULL,
    "volumeLabel" text NOT NULL,
    "targetCount" integer DEFAULT 3 NOT NULL,
    "discountPct" integer DEFAULT 10 NOT NULL,
    status text DEFAULT 'OPEN'::text NOT NULL,
    "consultantId" text,
    "expiresAt" timestamp(3) without time zone NOT NULL,
    "createdAt" timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL
);

CREATE TABLE public."GroupDealParticipant" (
    id text NOT NULL,
    "dealId" text NOT NULL,
    name text NOT NULL,
    phone text NOT NULL,
    "couponCode" text,
    "createdAt" timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL
);

CREATE TABLE public."JournalEntry" (
    id text NOT NULL,
    date timestamp(3) without time zone NOT NULL,
    journal text DEFAULT 'OD'::text NOT NULL,
    label text NOT NULL,
    reference text,
    lines jsonb NOT NULL,
    template text,
    "createdBy" text,
    "createdAt" timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    "updatedAt" timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL
);

CREATE TABLE public."Livreur" (
    id text NOT NULL,
    name text NOT NULL,
    phone text NOT NULL,
    active boolean DEFAULT true NOT NULL,
    "lastLat" double precision,
    "lastLng" double precision,
    "lastSeenAt" timestamp(3) without time zone,
    "createdAt" timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    "walletProvider" text,
    "walletNumber" text,
    status text DEFAULT 'ACTIF'::text NOT NULL,
    vehicle text,
    zone text,
    "idNumber" text,
    "lastAccuracy" double precision,
    "lastSpeed" double precision,
    "lastHeading" double precision,
    "idType" text,
    "docsVerifiedAt" timestamp(3) without time zone,
    "rejectReason" text
);

CREATE TABLE public."LivreurDocument" (
    id text NOT NULL,
    "livreurId" text NOT NULL,
    kind text NOT NULL,
    side text DEFAULT 'RECTO'::text NOT NULL,
    mime text NOT NULL,
    size integer NOT NULL,
    data bytea NOT NULL,
    "createdAt" timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL
);

CREATE TABLE public."LivreurEarning" (
    id text NOT NULL,
    "livreurId" text NOT NULL,
    "orderId" text NOT NULL,
    amount integer NOT NULL,
    status text DEFAULT 'A_VERSER'::text NOT NULL,
    provider text,
    "providerRef" text,
    error text,
    "createdAt" timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    "updatedAt" timestamp(3) without time zone NOT NULL
);

CREATE TABLE public."LivreurPing" (
    id text NOT NULL,
    "livreurId" text NOT NULL,
    lat double precision NOT NULL,
    lng double precision NOT NULL,
    accuracy double precision,
    speed double precision,
    heading double precision,
    "createdAt" timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL
);

CREATE TABLE public."LoginAttempt" (
    identifiant text NOT NULL,
    count integer DEFAULT 0 NOT NULL,
    "windowStart" timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    "lockedUntil" timestamp(3) without time zone,
    "updatedAt" timestamp(3) without time zone NOT NULL
);

CREATE TABLE public."LoyaltyAccount" (
    id text NOT NULL,
    phone text NOT NULL,
    name text,
    points integer DEFAULT 0 NOT NULL,
    lifetime integer DEFAULT 0 NOT NULL,
    "createdAt" timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    "updatedAt" timestamp(3) without time zone NOT NULL
);

CREATE TABLE public."LoyaltyEvent" (
    id text NOT NULL,
    "accountId" text NOT NULL,
    type text NOT NULL,
    points integer NOT NULL,
    "orderId" text,
    note text,
    "createdAt" timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL
);

CREATE TABLE public."MarketingAsset" (
    id text NOT NULL,
    title text NOT NULL,
    "fileUrl" text NOT NULL,
    category text DEFAULT 'Général'::text NOT NULL,
    "createdAt" timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    caption text
);

CREATE TABLE public."MonthlyTarget" (
    id text NOT NULL,
    "consultantId" text,
    year integer NOT NULL,
    month integer NOT NULL,
    "targetRevenue" integer NOT NULL,
    "createdAt" timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL
);

CREATE TABLE public."Notification" (
    id text NOT NULL,
    "userId" text NOT NULL,
    "orderId" text,
    title text NOT NULL,
    message text NOT NULL,
    read boolean DEFAULT false NOT NULL,
    "createdAt" timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL
);

CREATE TABLE public."Offer" (
    id text NOT NULL,
    title text NOT NULL,
    slug text NOT NULL,
    occasion text,
    description text DEFAULT ''::text NOT NULL,
    image text,
    "productIds" text[] DEFAULT '{}'::text[] NOT NULL,
    "packPrice" integer NOT NULL,
    "startsAt" timestamp(3) without time zone NOT NULL,
    "endsAt" timestamp(3) without time zone NOT NULL,
    active boolean DEFAULT true NOT NULL,
    "createdAt" timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL
);

CREATE TABLE public."Order" (
    id text NOT NULL,
    "customerName" text NOT NULL,
    "customerEmail" text,
    "customerPhone" text,
    address text,
    status public."OrderStatus" DEFAULT 'NON_PAYEE'::public."OrderStatus" NOT NULL,
    total integer NOT NULL,
    "createdAt" timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    "updatedAt" timestamp(3) without time zone NOT NULL,
    "consultantId" text,
    "customerId" text,
    "deliveryLat" double precision,
    "deliveryLng" double precision,
    "deliveryMode" public."DeliveryMode" DEFAULT 'RETRAIT_CONSULTANT'::public."DeliveryMode" NOT NULL,
    "livreurId" text,
    "couponId" text,
    "deliveryFee" integer DEFAULT 0 NOT NULL,
    "deliveryZoneId" text,
    "discountAmount" integer DEFAULT 0 NOT NULL,
    "paymentMethod" public."PaymentMethod" DEFAULT 'A_LA_LIVRAISON'::public."PaymentMethod" NOT NULL,
    "paymentStatus" public."PaymentStatus" DEFAULT 'EN_ATTENTE'::public."PaymentStatus" NOT NULL,
    "paidAt" timestamp(3) without time zone,
    "paymentRef" text,
    "giftWrap" boolean DEFAULT false NOT NULL,
    "giftMessage" text,
    "deliveryStatus" text,
    "deliveryDistanceKm" double precision,
    "deliveryCode" text,
    "deliveredAt" timestamp(3) without time zone,
    "livreurShare" integer DEFAULT 0 NOT NULL,
    "deliveryTarget" text,
    "deliveryContactName" text,
    "deliveryContactPhone" text,
    "stockState" text,
    "deliveryApprox" boolean DEFAULT false NOT NULL,
    "deliveryPlace" text,
    "isReservation" boolean DEFAULT false NOT NULL,
    "depositAmount" integer DEFAULT 0 NOT NULL,
    "depositPaidAt" timestamp(3) without time zone,
    "reservationStatus" text,
    "reservationDelay" text,
    "reservationReadyAt" timestamp(3) without time zone,
    "refundedAt" timestamp(3) without time zone,
    "refundNote" text,
    "refundChannel" text,
    "offerTitle" text,
    channel text DEFAULT 'SITE'::text NOT NULL,
    "giftOccasion" text,
    "giftVoiceUrl" text,
    "giftFrom" text,
    "giftCardId" text,
    "subscriptionId" text,
    "installmentCount" integer DEFAULT 0 NOT NULL,
    "installmentsPaid" integer DEFAULT 0 NOT NULL,
    "installmentIntervalDays" integer DEFAULT 15 NOT NULL,
    "installmentRefs" text[] DEFAULT ARRAY[]::text[] NOT NULL,
    "installmentNextDue" timestamp(3) without time zone,
    "installmentPaidDates" timestamp(3) without time zone[] DEFAULT (ARRAY[]::timestamp without time zone[])::timestamp(3) without time zone[] NOT NULL,
    "deliveredDistanceM" integer,
    "arrivingNotifiedAt" timestamp(3) without time zone,
    "paidBeforeChange" integer DEFAULT 0 NOT NULL,
    "avoirRefunded" integer DEFAULT 0 NOT NULL,
    "refundPenalty" integer DEFAULT 0 NOT NULL
);

CREATE TABLE public."OrderItem" (
    id text NOT NULL,
    "orderId" text NOT NULL,
    "productId" text,
    "productName" text NOT NULL,
    "volumeLabel" text NOT NULL,
    price integer NOT NULL,
    quantity integer NOT NULL,
    "variantId" text
);

CREATE TABLE public."OrderItemChange" (
    id text NOT NULL,
    "orderId" text NOT NULL,
    "oldProductId" text,
    "oldName" text NOT NULL,
    "oldVolume" text NOT NULL,
    "oldPrice" integer NOT NULL,
    "newProductId" text NOT NULL,
    "newName" text NOT NULL,
    "newVolume" text NOT NULL,
    "newPrice" integer NOT NULL,
    quantity integer NOT NULL,
    difference integer NOT NULL,
    settlement text NOT NULL,
    "byRole" text NOT NULL,
    "byName" text,
    "createdAt" timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL
);

CREATE TABLE public."OrderStatusHistory" (
    id text NOT NULL,
    "orderId" text NOT NULL,
    status public."OrderStatus" NOT NULL,
    "createdAt" timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL
);

CREATE TABLE public."PasswordResetToken" (
    id text NOT NULL,
    "tokenHash" text NOT NULL,
    "userId" text NOT NULL,
    "expiresAt" timestamp(3) without time zone NOT NULL,
    "createdAt" timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL
);

CREATE TABLE public."Payout" (
    id text NOT NULL,
    "consultantId" text NOT NULL,
    amount integer NOT NULL,
    provider text NOT NULL,
    "walletNumber" text NOT NULL,
    status text DEFAULT 'EN_COURS'::text NOT NULL,
    "providerRef" text,
    error text,
    "createdAt" timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    "updatedAt" timestamp(3) without time zone NOT NULL
);

CREATE TABLE public."Product" (
    id text NOT NULL,
    number integer,
    slug text NOT NULL,
    name text NOT NULL,
    category text NOT NULL,
    family text,
    "topNotes" text[],
    "heartNotes" text[],
    "baseNotes" text[],
    "shortDescription" text NOT NULL,
    "longDescription" text[],
    "testerPrice" integer,
    volumes jsonb,
    "regularPrice" integer,
    "reviewCount" integer DEFAULT 0 NOT NULL,
    rating double precision DEFAULT 4.5 NOT NULL,
    badge text,
    "colorFrom" text DEFAULT '#16233a'::text NOT NULL,
    "colorTo" text DEFAULT '#c9997a'::text NOT NULL,
    photo text,
    "isOfficial" boolean DEFAULT true NOT NULL,
    "createdAt" timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    "updatedAt" timestamp(3) without time zone NOT NULL,
    "lowStockThreshold" integer DEFAULT 5 NOT NULL,
    stock integer DEFAULT 0 NOT NULL,
    "publicPrice" integer,
    "choganCode" text,
    "inspiredBy" text,
    "inspiredBrand" text,
    gallery text[] DEFAULT '{}'::text[] NOT NULL,
    "choganCheckedAt" timestamp(3) without time zone,
    "shortDescriptionIt" text,
    "longDescriptionIt" text[] DEFAULT ARRAY[]::text[] NOT NULL
);

CREATE TABLE public."ProductVariant" (
    id text NOT NULL,
    "productId" text NOT NULL,
    "volumeLabel" text NOT NULL,
    stock integer DEFAULT 0 NOT NULL,
    "lowStockThreshold" integer DEFAULT 5 NOT NULL,
    code text
);

CREATE TABLE public."PromoCode" (
    id text NOT NULL,
    code text NOT NULL,
    "consultantId" text NOT NULL,
    "discountPct" integer DEFAULT 5 NOT NULL,
    description text,
    "usageLimit" integer DEFAULT 0 NOT NULL,
    "usedCount" integer DEFAULT 0 NOT NULL,
    "expiresAt" timestamp(3) without time zone,
    "createdAt" timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL
);

CREATE TABLE public."ProtocolSignature" (
    id text NOT NULL,
    version integer NOT NULL,
    "textHash" text NOT NULL,
    text text NOT NULL,
    "signerName" text NOT NULL,
    "idType" text,
    "idNumber" text,
    address text,
    phone text,
    image bytea NOT NULL,
    ip text,
    "userAgent" text,
    "signedAt" timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    "applicationId" text,
    "consultantId" text
);

CREATE TABLE public."QuizResult" (
    id text NOT NULL,
    "consultantId" text NOT NULL,
    "quizId" text NOT NULL,
    score integer NOT NULL,
    total integer NOT NULL,
    "createdAt" timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    "updatedAt" timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL
);

CREATE TABLE public."RateLimitBucket" (
    key text NOT NULL,
    count integer DEFAULT 0 NOT NULL,
    "resetAt" timestamp(3) without time zone NOT NULL
);

CREATE TABLE public."Referral" (
    id text NOT NULL,
    code text NOT NULL,
    "referrerId" text,
    "createdAt" timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    "expiresAt" timestamp(3) without time zone,
    "usedAt" timestamp(3) without time zone,
    "usedById" text,
    "rewardPoints" integer DEFAULT 2000 NOT NULL
);

CREATE TABLE public."Return" (
    id text NOT NULL,
    "orderId" text NOT NULL,
    reason text NOT NULL,
    amount integer NOT NULL,
    status public."ReturnStatus" DEFAULT 'EN_ATTENTE'::public."ReturnStatus" NOT NULL,
    "createdAt" timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    "processedAt" timestamp(3) without time zone
);

CREATE TABLE public."Review" (
    id text NOT NULL,
    "productId" text NOT NULL,
    "orderId" text,
    "authorName" text NOT NULL,
    rating integer NOT NULL,
    comment text NOT NULL,
    approved boolean DEFAULT false NOT NULL,
    "createdAt" timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    photo text
);

CREATE TABLE public."Setting" (
    key text NOT NULL,
    value text NOT NULL
);

CREATE TABLE public."ShopEvent" (
    id text NOT NULL,
    "consultantId" text NOT NULL,
    kind text NOT NULL,
    "productId" text,
    sid text,
    "createdAt" timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    source text
);

CREATE TABLE public."SpecialTerms" (
    id text NOT NULL,
    name text NOT NULL,
    active boolean DEFAULT true NOT NULL,
    note text,
    "collectMethods" text[] DEFAULT ARRAY[]::text[] NOT NULL,
    "creditLimit" integer DEFAULT 0 NOT NULL,
    "sellerPct" double precision,
    "level1Pct" double precision,
    "level2Pct" double precision,
    zones jsonb DEFAULT '[]'::jsonb NOT NULL,
    "createdAt" timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    "updatedAt" timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL
);

CREATE TABLE public."SponsorCode" (
    id text NOT NULL,
    code text NOT NULL,
    "consultantId" text NOT NULL,
    label text,
    active boolean DEFAULT true NOT NULL,
    "createdBy" text,
    "createdAt" timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL
);

CREATE TABLE public."StockMovement" (
    id text NOT NULL,
    "productId" text NOT NULL,
    "variantId" text,
    "userId" text,
    delta integer NOT NULL,
    "previousStock" integer NOT NULL,
    "nextStock" integer NOT NULL,
    reason text NOT NULL,
    "createdAt" timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    kind text DEFAULT 'AJUSTEMENT'::text NOT NULL,
    "orderId" text,
    reference text
);

CREATE TABLE public."Subscription" (
    id text NOT NULL,
    token text NOT NULL,
    "customerName" text NOT NULL,
    "customerPhone" text NOT NULL,
    "customerEmail" text,
    "consultantId" text,
    items jsonb NOT NULL,
    "intervalDays" integer DEFAULT 45 NOT NULL,
    "discountPct" integer DEFAULT 5 NOT NULL,
    delivery jsonb,
    status text DEFAULT 'ACTIVE'::text NOT NULL,
    "nextRunAt" timestamp(3) without time zone NOT NULL,
    "remindedAt" timestamp(3) without time zone,
    "lastOrderId" text,
    "sourceOrderId" text,
    "ordersCount" integer DEFAULT 0 NOT NULL,
    "createdAt" timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    "updatedAt" timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL
);

CREATE TABLE public."User" (
    id text NOT NULL,
    email text,
    "passwordHash" text NOT NULL,
    name text NOT NULL,
    role public."Role" DEFAULT 'CONSULTANT'::public."Role" NOT NULL,
    "createdAt" timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    "consultantId" text,
    "livreurId" text,
    phone text,
    "customerId" text,
    active boolean DEFAULT true NOT NULL,
    "lastLoginAt" timestamp(3) without time zone,
    "profileId" text,
    CONSTRAINT "User_email_or_phone_check" CHECK (((email IS NOT NULL) OR (phone IS NOT NULL)))
);

CREATE TABLE public."WalletTransaction" (
    id text NOT NULL,
    "ownerType" text NOT NULL,
    "ownerId" text NOT NULL,
    amount integer NOT NULL,
    kind text NOT NULL,
    status text DEFAULT 'VALIDE'::text NOT NULL,
    provider text,
    phone text,
    "providerRef" text,
    "sourceId" text,
    "orderId" text,
    note text,
    error text,
    "createdBy" text,
    "createdAt" timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    "updatedAt" timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL
);

CREATE TABLE public."WhatsAppCampaign" (
    id text NOT NULL,
    title text NOT NULL,
    body text NOT NULL,
    audience jsonb NOT NULL,
    status text DEFAULT 'BROUILLON'::text NOT NULL,
    total integer DEFAULT 0 NOT NULL,
    sent integer DEFAULT 0 NOT NULL,
    failed integer DEFAULT 0 NOT NULL,
    "createdBy" text,
    "createdAt" timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    "sentAt" timestamp(3) without time zone
);

CREATE TABLE public."WhatsAppMessage" (
    id text NOT NULL,
    direction text NOT NULL,
    "toNumber" text NOT NULL,
    kind text NOT NULL,
    body text NOT NULL,
    status text NOT NULL,
    "providerId" text,
    error text,
    "createdAt" timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    "campaignId" text
);

CREATE TABLE public."WhatsAppThread" (
    phone text NOT NULL,
    name text,
    "lastMessageAt" timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    "lastReadAt" timestamp(3) without time zone,
    "botPausedUntil" timestamp(3) without time zone,
    "createdAt" timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    "consultantId" text,
    "assignedAt" timestamp(3) without time zone,
    "assignedSource" text,
    "customAttributes" jsonb DEFAULT '{}'::jsonb NOT NULL,
    "kwingoContactId" text
);

CREATE TABLE public."WishlistItem" (
    id text NOT NULL,
    phone text NOT NULL,
    "productId" text NOT NULL,
    "createdAt" timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL
);

ALTER TABLE ONLY public."AbandonedCart"
    ADD CONSTRAINT "AbandonedCart_pkey" PRIMARY KEY (id);

ALTER TABLE ONLY public."AccessProfile"
    ADD CONSTRAINT "AccessProfile_pkey" PRIMARY KEY (id);

ALTER TABLE ONLY public."AccountingPeriod"
    ADD CONSTRAINT "AccountingPeriod_pkey" PRIMARY KEY (month);

ALTER TABLE ONLY public."ActivityLog"
    ADD CONSTRAINT "ActivityLog_pkey" PRIMARY KEY (id);

ALTER TABLE ONLY public."AnalyticsEvent"
    ADD CONSTRAINT "AnalyticsEvent_pkey" PRIMARY KEY (id);

ALTER TABLE ONLY public."Announcement"
    ADD CONSTRAINT "Announcement_pkey" PRIMARY KEY (id);

ALTER TABLE ONLY public."AutomationSent"
    ADD CONSTRAINT "AutomationSent_pkey" PRIMARY KEY (key);

ALTER TABLE ONLY public."BlogPost"
    ADD CONSTRAINT "BlogPost_pkey" PRIMARY KEY (id);

ALTER TABLE ONLY public."BotBan"
    ADD CONSTRAINT "BotBan_pkey" PRIMARY KEY (key);

ALTER TABLE ONLY public."BotBlockStat"
    ADD CONSTRAINT "BotBlockStat_pkey" PRIMARY KEY (day, reason);

ALTER TABLE ONLY public."Budget"
    ADD CONSTRAINT "Budget_pkey" PRIMARY KEY (id);

ALTER TABLE ONLY public."CashCount"
    ADD CONSTRAINT "CashCount_pkey" PRIMARY KEY (id);

ALTER TABLE ONLY public."Category"
    ADD CONSTRAINT "Category_pkey" PRIMARY KEY (id);

ALTER TABLE ONLY public."Challenge"
    ADD CONSTRAINT "Challenge_pkey" PRIMARY KEY (id);

ALTER TABLE ONLY public."ChoganPriceChange"
    ADD CONSTRAINT "ChoganPriceChange_pkey" PRIMARY KEY (id);

ALTER TABLE ONLY public."CommissionEntry"
    ADD CONSTRAINT "CommissionEntry_pkey" PRIMARY KEY (id);

ALTER TABLE ONLY public."CommissionPayment"
    ADD CONSTRAINT "CommissionPayment_pkey" PRIMARY KEY (id);

ALTER TABLE ONLY public."ConsultantApplication"
    ADD CONSTRAINT "ConsultantApplication_pkey" PRIMARY KEY (id);

ALTER TABLE ONLY public."ConsultantPiece"
    ADD CONSTRAINT "ConsultantPiece_pkey" PRIMARY KEY ("consultantId");

ALTER TABLE ONLY public."Consultant"
    ADD CONSTRAINT "Consultant_pkey" PRIMARY KEY (id);

ALTER TABLE ONLY public."ContactMessage"
    ADD CONSTRAINT "ContactMessage_pkey" PRIMARY KEY (id);

ALTER TABLE ONLY public."Coupon"
    ADD CONSTRAINT "Coupon_pkey" PRIMARY KEY (id);

ALTER TABLE ONLY public."Customer"
    ADD CONSTRAINT "Customer_pkey" PRIMARY KEY (id);

ALTER TABLE ONLY public."DeliveryEvent"
    ADD CONSTRAINT "DeliveryEvent_pkey" PRIMARY KEY (id);

ALTER TABLE ONLY public."DeliveryZone"
    ADD CONSTRAINT "DeliveryZone_pkey" PRIMARY KEY (id);

ALTER TABLE ONLY public."Expense"
    ADD CONSTRAINT "Expense_pkey" PRIMARY KEY (id);

ALTER TABLE ONLY public."FastStartBonus"
    ADD CONSTRAINT "FastStartBonus_pkey" PRIMARY KEY (id);

ALTER TABLE ONLY public."FraudFlag"
    ADD CONSTRAINT "FraudFlag_pkey" PRIMARY KEY (id);

ALTER TABLE ONLY public."GeocodeCache"
    ADD CONSTRAINT "GeocodeCache_pkey" PRIMARY KEY (query);

ALTER TABLE ONLY public."GiftCard"
    ADD CONSTRAINT "GiftCard_code_key" UNIQUE (code);

ALTER TABLE ONLY public."GiftCard"
    ADD CONSTRAINT "GiftCard_pkey" PRIMARY KEY (id);

ALTER TABLE ONLY public."GoodsCreditDeduction"
    ADD CONSTRAINT "GoodsCreditDeduction_pkey" PRIMARY KEY (id);

ALTER TABLE ONLY public."GoodsCredit"
    ADD CONSTRAINT "GoodsCredit_pkey" PRIMARY KEY (id);

ALTER TABLE ONLY public."GroupDealParticipant"
    ADD CONSTRAINT "GroupDealParticipant_couponCode_key" UNIQUE ("couponCode");

ALTER TABLE ONLY public."GroupDealParticipant"
    ADD CONSTRAINT "GroupDealParticipant_dealId_phone_key" UNIQUE ("dealId", phone);

ALTER TABLE ONLY public."GroupDealParticipant"
    ADD CONSTRAINT "GroupDealParticipant_pkey" PRIMARY KEY (id);

ALTER TABLE ONLY public."GroupDeal"
    ADD CONSTRAINT "GroupDeal_pkey" PRIMARY KEY (id);

ALTER TABLE ONLY public."JournalEntry"
    ADD CONSTRAINT "JournalEntry_pkey" PRIMARY KEY (id);

ALTER TABLE ONLY public."LivreurDocument"
    ADD CONSTRAINT "LivreurDocument_pkey" PRIMARY KEY (id);

ALTER TABLE ONLY public."LivreurEarning"
    ADD CONSTRAINT "LivreurEarning_pkey" PRIMARY KEY (id);

ALTER TABLE ONLY public."LivreurPing"
    ADD CONSTRAINT "LivreurPing_pkey" PRIMARY KEY (id);

ALTER TABLE ONLY public."Livreur"
    ADD CONSTRAINT "Livreur_pkey" PRIMARY KEY (id);

ALTER TABLE ONLY public."LoginAttempt"
    ADD CONSTRAINT "LoginAttempt_pkey" PRIMARY KEY (identifiant);

ALTER TABLE ONLY public."LoyaltyAccount"
    ADD CONSTRAINT "LoyaltyAccount_pkey" PRIMARY KEY (id);

ALTER TABLE ONLY public."LoyaltyEvent"
    ADD CONSTRAINT "LoyaltyEvent_pkey" PRIMARY KEY (id);

ALTER TABLE ONLY public."MarketingAsset"
    ADD CONSTRAINT "MarketingAsset_pkey" PRIMARY KEY (id);

ALTER TABLE ONLY public."MonthlyTarget"
    ADD CONSTRAINT "MonthlyTarget_pkey" PRIMARY KEY (id);

ALTER TABLE ONLY public."Notification"
    ADD CONSTRAINT "Notification_pkey" PRIMARY KEY (id);

ALTER TABLE ONLY public."Offer"
    ADD CONSTRAINT "Offer_pkey" PRIMARY KEY (id);

ALTER TABLE ONLY public."OrderItemChange"
    ADD CONSTRAINT "OrderItemChange_pkey" PRIMARY KEY (id);

ALTER TABLE ONLY public."OrderItem"
    ADD CONSTRAINT "OrderItem_pkey" PRIMARY KEY (id);

ALTER TABLE ONLY public."OrderStatusHistory"
    ADD CONSTRAINT "OrderStatusHistory_pkey" PRIMARY KEY (id);

ALTER TABLE ONLY public."Order"
    ADD CONSTRAINT "Order_pkey" PRIMARY KEY (id);

ALTER TABLE ONLY public."PasswordResetToken"
    ADD CONSTRAINT "PasswordResetToken_pkey" PRIMARY KEY (id);

ALTER TABLE ONLY public."Payout"
    ADD CONSTRAINT "Payout_pkey" PRIMARY KEY (id);

ALTER TABLE ONLY public."ProductVariant"
    ADD CONSTRAINT "ProductVariant_pkey" PRIMARY KEY (id);

ALTER TABLE ONLY public."Product"
    ADD CONSTRAINT "Product_pkey" PRIMARY KEY (id);

ALTER TABLE ONLY public."PromoCode"
    ADD CONSTRAINT "PromoCode_pkey" PRIMARY KEY (id);

ALTER TABLE ONLY public."ProtocolSignature"
    ADD CONSTRAINT "ProtocolSignature_pkey" PRIMARY KEY (id);

ALTER TABLE ONLY public."QuizResult"
    ADD CONSTRAINT "QuizResult_pkey" PRIMARY KEY (id);

ALTER TABLE ONLY public."RateLimitBucket"
    ADD CONSTRAINT "RateLimitBucket_pkey" PRIMARY KEY (key);

ALTER TABLE ONLY public."Referral"
    ADD CONSTRAINT "Referral_pkey" PRIMARY KEY (id);

ALTER TABLE ONLY public."Return"
    ADD CONSTRAINT "Return_pkey" PRIMARY KEY (id);

ALTER TABLE ONLY public."Review"
    ADD CONSTRAINT "Review_pkey" PRIMARY KEY (id);

ALTER TABLE ONLY public."Setting"
    ADD CONSTRAINT "Setting_pkey" PRIMARY KEY (key);

ALTER TABLE ONLY public."ShopEvent"
    ADD CONSTRAINT "ShopEvent_pkey" PRIMARY KEY (id);

ALTER TABLE ONLY public."SpecialTerms"
    ADD CONSTRAINT "SpecialTerms_pkey" PRIMARY KEY (id);

ALTER TABLE ONLY public."SponsorCode"
    ADD CONSTRAINT "SponsorCode_pkey" PRIMARY KEY (id);

ALTER TABLE ONLY public."StockMovement"
    ADD CONSTRAINT "StockMovement_pkey" PRIMARY KEY (id);

ALTER TABLE ONLY public."Subscription"
    ADD CONSTRAINT "Subscription_pkey" PRIMARY KEY (id);

ALTER TABLE ONLY public."Subscription"
    ADD CONSTRAINT "Subscription_token_key" UNIQUE (token);

ALTER TABLE ONLY public."User"
    ADD CONSTRAINT "User_pkey" PRIMARY KEY (id);

ALTER TABLE ONLY public."WalletTransaction"
    ADD CONSTRAINT "WalletTransaction_pkey" PRIMARY KEY (id);

ALTER TABLE ONLY public."WhatsAppCampaign"
    ADD CONSTRAINT "WhatsAppCampaign_pkey" PRIMARY KEY (id);

ALTER TABLE ONLY public."WhatsAppMessage"
    ADD CONSTRAINT "WhatsAppMessage_pkey" PRIMARY KEY (id);

ALTER TABLE ONLY public."WhatsAppThread"
    ADD CONSTRAINT "WhatsAppThread_pkey" PRIMARY KEY (phone);

ALTER TABLE ONLY public."WishlistItem"
    ADD CONSTRAINT "WishlistItem_pkey" PRIMARY KEY (id);

CREATE INDEX "AbandonedCart_phone_idx" ON public."AbandonedCart" USING btree (phone);

CREATE INDEX "AbandonedCart_updatedAt_idx" ON public."AbandonedCart" USING btree ("updatedAt");

CREATE UNIQUE INDEX "AccessProfile_name_key" ON public."AccessProfile" USING btree (name);

CREATE INDEX "ActivityLog_createdAt_idx" ON public."ActivityLog" USING btree ("createdAt");

CREATE INDEX "AnalyticsEvent_consultantId_createdAt_idx" ON public."AnalyticsEvent" USING btree ("consultantId", "createdAt");

CREATE INDEX "AnalyticsEvent_createdAt_idx" ON public."AnalyticsEvent" USING btree ("createdAt");

CREATE INDEX "AnalyticsEvent_name_createdAt_idx" ON public."AnalyticsEvent" USING btree (name, "createdAt");

CREATE INDEX "AnalyticsEvent_source_createdAt_idx" ON public."AnalyticsEvent" USING btree (source, "createdAt");

CREATE INDEX "Announcement_pinned_createdAt_idx" ON public."Announcement" USING btree (pinned, "createdAt");

CREATE UNIQUE INDEX "BlogPost_slug_key" ON public."BlogPost" USING btree (slug);

CREATE INDEX "BotBan_until_idx" ON public."BotBan" USING btree (until);

CREATE UNIQUE INDEX "Budget_month_account_key" ON public."Budget" USING btree (month, account);

CREATE INDEX "CashCount_account_date_idx" ON public."CashCount" USING btree (account, date);

CREATE UNIQUE INDEX "Category_slug_key" ON public."Category" USING btree (slug);

CREATE INDEX "Challenge_active_endsAt_idx" ON public."Challenge" USING btree (active, "endsAt");

CREATE INDEX "ChoganPriceChange_detectedAt_idx" ON public."ChoganPriceChange" USING btree ("detectedAt");

CREATE INDEX "CommissionEntry_consultantId_status_idx" ON public."CommissionEntry" USING btree ("consultantId", status);

CREATE UNIQUE INDEX "CommissionEntry_orderId_consultantId_level_key" ON public."CommissionEntry" USING btree ("orderId", "consultantId", level);

CREATE INDEX "CommissionPayment_consultantId_idx" ON public."CommissionPayment" USING btree ("consultantId");

CREATE INDEX "ConsultantApplication_email_idx" ON public."ConsultantApplication" USING btree (email);

CREATE INDEX "ConsultantApplication_status_createdAt_idx" ON public."ConsultantApplication" USING btree (status, "createdAt");

CREATE INDEX "Consultant_archivedAt_idx" ON public."Consultant" USING btree ("archivedAt");

CREATE INDEX "Consultant_specialTermsId_idx" ON public."Consultant" USING btree ("specialTermsId");

CREATE INDEX "Consultant_sponsorId_idx" ON public."Consultant" USING btree ("sponsorId");

CREATE INDEX "ContactMessage_read_createdAt_idx" ON public."ContactMessage" USING btree (read, "createdAt");

CREATE UNIQUE INDEX "Coupon_code_key" ON public."Coupon" USING btree (code);

CREATE UNIQUE INDEX "Customer_avoirCode_key" ON public."Customer" USING btree ("avoirCode");

CREATE INDEX "Customer_consultantId_idx" ON public."Customer" USING btree ("consultantId");

CREATE UNIQUE INDEX "Customer_phone_key" ON public."Customer" USING btree (phone);

CREATE INDEX "DeliveryEvent_orderId_idx" ON public."DeliveryEvent" USING btree ("orderId");

CREATE INDEX "Expense_date_idx" ON public."Expense" USING btree (date);

CREATE UNIQUE INDEX "FastStartBonus_sponsorId_sponsoreeId_key" ON public."FastStartBonus" USING btree ("sponsorId", "sponsoreeId");

CREATE INDEX "FraudFlag_consultant_idx" ON public."FraudFlag" USING btree ("consultantId");

CREATE UNIQUE INDEX "FraudFlag_key_key" ON public."FraudFlag" USING btree (key);

CREATE INDEX "FraudFlag_status_idx" ON public."FraudFlag" USING btree (status);

CREATE INDEX "GiftCard_status_idx" ON public."GiftCard" USING btree (status);

CREATE INDEX "GoodsCreditDeduction_creditId_createdAt_idx" ON public."GoodsCreditDeduction" USING btree ("creditId", "createdAt");

CREATE INDEX "GoodsCreditDeduction_orderId_idx" ON public."GoodsCreditDeduction" USING btree ("orderId");

CREATE UNIQUE INDEX "GoodsCreditDeduction_vente_unique" ON public."GoodsCreditDeduction" USING btree ("creditId", "orderId") WHERE (kind = 'VENTE'::text);

CREATE INDEX "GoodsCredit_consultantId_status_idx" ON public."GoodsCredit" USING btree ("consultantId", status);

CREATE UNIQUE INDEX "GoodsCredit_reference_key" ON public."GoodsCredit" USING btree (reference);

CREATE INDEX "GroupDealParticipant_dealId_createdAt_idx" ON public."GroupDealParticipant" USING btree ("dealId", "createdAt");

CREATE INDEX "GroupDeal_consultantId_createdAt_idx" ON public."GroupDeal" USING btree ("consultantId", "createdAt");

CREATE INDEX "GroupDeal_status_expiresAt_idx" ON public."GroupDeal" USING btree (status, "expiresAt");

CREATE INDEX "JournalEntry_date_idx" ON public."JournalEntry" USING btree (date);

CREATE INDEX "LivreurDocument_livreurId_idx" ON public."LivreurDocument" USING btree ("livreurId");

CREATE INDEX "LivreurEarning_livreurId_status_idx" ON public."LivreurEarning" USING btree ("livreurId", status);

CREATE UNIQUE INDEX "LivreurEarning_orderId_key" ON public."LivreurEarning" USING btree ("orderId");

CREATE INDEX "LivreurPing_livreurId_createdAt_idx" ON public."LivreurPing" USING btree ("livreurId", "createdAt");

CREATE INDEX "Livreur_status_idx" ON public."Livreur" USING btree (status);

CREATE UNIQUE INDEX "LoyaltyAccount_phone_key" ON public."LoyaltyAccount" USING btree (phone);

CREATE INDEX "LoyaltyEvent_accountId_idx" ON public."LoyaltyEvent" USING btree ("accountId");

CREATE UNIQUE INDEX "MonthlyTarget_consultantId_year_month_key" ON public."MonthlyTarget" USING btree ("consultantId", year, month);

CREATE INDEX "Notification_userId_idx" ON public."Notification" USING btree ("userId");

CREATE INDEX "Offer_active_endsAt_idx" ON public."Offer" USING btree (active, "endsAt");

CREATE UNIQUE INDEX "Offer_slug_key" ON public."Offer" USING btree (slug);

CREATE INDEX "OrderItemChange_orderId_idx" ON public."OrderItemChange" USING btree ("orderId");

CREATE INDEX "OrderStatusHistory_orderId_idx" ON public."OrderStatusHistory" USING btree ("orderId");

CREATE INDEX "Order_channel_idx" ON public."Order" USING btree (channel);

CREATE INDEX "Order_consultantId_idx" ON public."Order" USING btree ("consultantId");

CREATE INDEX "Order_couponId_idx" ON public."Order" USING btree ("couponId");

CREATE INDEX "Order_customerId_idx" ON public."Order" USING btree ("customerId");

CREATE INDEX "Order_deliveryZoneId_idx" ON public."Order" USING btree ("deliveryZoneId");

CREATE INDEX "Order_installmentNextDue_idx" ON public."Order" USING btree ("installmentNextDue") WHERE ("installmentCount" >= 2);

CREATE INDEX "Order_isReservation_reservationStatus_idx" ON public."Order" USING btree ("isReservation", "reservationStatus");

CREATE INDEX "Order_livreurId_idx" ON public."Order" USING btree ("livreurId");

CREATE INDEX "PasswordResetToken_expiresAt_idx" ON public."PasswordResetToken" USING btree ("expiresAt");

CREATE UNIQUE INDEX "PasswordResetToken_tokenHash_key" ON public."PasswordResetToken" USING btree ("tokenHash");

CREATE INDEX "PasswordResetToken_userId_idx" ON public."PasswordResetToken" USING btree ("userId");

CREATE INDEX "Payout_consultantId_idx" ON public."Payout" USING btree ("consultantId");

CREATE INDEX "Payout_status_idx" ON public."Payout" USING btree (status);

CREATE UNIQUE INDEX "ProductVariant_productId_volumeLabel_key" ON public."ProductVariant" USING btree ("productId", "volumeLabel");

CREATE INDEX "Product_category_idx" ON public."Product" USING btree (category);

CREATE INDEX "Product_choganCode_idx" ON public."Product" USING btree ("choganCode");

CREATE UNIQUE INDEX "Product_slug_key" ON public."Product" USING btree (slug);

CREATE UNIQUE INDEX "PromoCode_code_key" ON public."PromoCode" USING btree (code);

CREATE INDEX "PromoCode_consultantId_idx" ON public."PromoCode" USING btree ("consultantId");

CREATE UNIQUE INDEX "ProtocolSignature_applicationId_key" ON public."ProtocolSignature" USING btree ("applicationId");

CREATE INDEX "ProtocolSignature_consultantId_idx" ON public."ProtocolSignature" USING btree ("consultantId");

CREATE UNIQUE INDEX "QuizResult_consultantId_quizId_key" ON public."QuizResult" USING btree ("consultantId", "quizId");

CREATE INDEX "RateLimitBucket_resetAt_idx" ON public."RateLimitBucket" USING btree ("resetAt");

CREATE INDEX "Referral_code_idx" ON public."Referral" USING btree (code);

CREATE UNIQUE INDEX "Referral_code_key" ON public."Referral" USING btree (code);

CREATE INDEX "Return_orderId_idx" ON public."Return" USING btree ("orderId");

CREATE INDEX "Review_productId_idx" ON public."Review" USING btree ("productId");

CREATE INDEX "ShopEvent_consultantId_createdAt_idx" ON public."ShopEvent" USING btree ("consultantId", "createdAt");

CREATE INDEX "ShopEvent_consultant_source_createdAt_idx" ON public."ShopEvent" USING btree ("consultantId", source, "createdAt");

CREATE INDEX "ShopEvent_sid_idx" ON public."ShopEvent" USING btree (sid);

CREATE UNIQUE INDEX "SponsorCode_code_key" ON public."SponsorCode" USING btree (code);

CREATE INDEX "SponsorCode_consultantId_idx" ON public."SponsorCode" USING btree ("consultantId");

CREATE INDEX "StockMovement_kind_createdAt_idx" ON public."StockMovement" USING btree (kind, "createdAt");

CREATE INDEX "StockMovement_orderId_idx" ON public."StockMovement" USING btree ("orderId");

CREATE INDEX "StockMovement_productId_createdAt_idx" ON public."StockMovement" USING btree ("productId", "createdAt");

CREATE INDEX "StockMovement_variantId_createdAt_idx" ON public."StockMovement" USING btree ("variantId", "createdAt");

CREATE INDEX "Subscription_phone_idx" ON public."Subscription" USING btree ("customerPhone");

CREATE INDEX "Subscription_status_next_idx" ON public."Subscription" USING btree (status, "nextRunAt");

CREATE UNIQUE INDEX "User_consultantId_key" ON public."User" USING btree ("consultantId");

CREATE UNIQUE INDEX "User_customerId_key" ON public."User" USING btree ("customerId");

CREATE UNIQUE INDEX "User_email_key" ON public."User" USING btree (email);

CREATE UNIQUE INDEX "User_livreurId_key" ON public."User" USING btree ("livreurId");

CREATE UNIQUE INDEX "User_phone_key" ON public."User" USING btree (phone);

CREATE INDEX "User_profileId_idx" ON public."User" USING btree ("profileId");

CREATE INDEX "WalletTransaction_ownerType_ownerId_status_idx" ON public."WalletTransaction" USING btree ("ownerType", "ownerId", status);

CREATE UNIQUE INDEX "WalletTransaction_sourceId_key" ON public."WalletTransaction" USING btree ("sourceId");

CREATE INDEX "WalletTransaction_status_kind_idx" ON public."WalletTransaction" USING btree (status, kind);

CREATE INDEX "WhatsAppMessage_createdAt_idx" ON public."WhatsAppMessage" USING btree ("createdAt");

CREATE INDEX "WhatsAppMessage_providerId_idx" ON public."WhatsAppMessage" USING btree ("providerId");

CREATE INDEX "WhatsAppMessage_toNumber_createdAt_idx" ON public."WhatsAppMessage" USING btree ("toNumber", "createdAt");

CREATE INDEX "WhatsAppThread_consultantId_idx" ON public."WhatsAppThread" USING btree ("consultantId");

CREATE INDEX "WhatsAppThread_lastMessageAt_idx" ON public."WhatsAppThread" USING btree ("lastMessageAt");

CREATE INDEX "WishlistItem_phone_idx" ON public."WishlistItem" USING btree (phone);

CREATE UNIQUE INDEX "WishlistItem_phone_productId_key" ON public."WishlistItem" USING btree (phone, "productId");

ALTER TABLE ONLY public."CommissionEntry"
    ADD CONSTRAINT "CommissionEntry_consultantId_fkey" FOREIGN KEY ("consultantId") REFERENCES public."Consultant"(id) ON UPDATE CASCADE ON DELETE CASCADE;

ALTER TABLE ONLY public."CommissionEntry"
    ADD CONSTRAINT "CommissionEntry_payoutId_fkey" FOREIGN KEY ("payoutId") REFERENCES public."Payout"(id) ON UPDATE CASCADE ON DELETE SET NULL;

ALTER TABLE ONLY public."CommissionPayment"
    ADD CONSTRAINT "CommissionPayment_consultantId_fkey" FOREIGN KEY ("consultantId") REFERENCES public."Consultant"(id) ON UPDATE CASCADE ON DELETE CASCADE;

ALTER TABLE ONLY public."ConsultantPiece"
    ADD CONSTRAINT "ConsultantPiece_consultantId_fkey" FOREIGN KEY ("consultantId") REFERENCES public."Consultant"(id) ON UPDATE CASCADE ON DELETE CASCADE;

ALTER TABLE ONLY public."Consultant"
    ADD CONSTRAINT "Consultant_specialTermsId_fkey" FOREIGN KEY ("specialTermsId") REFERENCES public."SpecialTerms"(id) ON UPDATE CASCADE ON DELETE SET NULL;

ALTER TABLE ONLY public."Consultant"
    ADD CONSTRAINT "Consultant_sponsorId_fkey" FOREIGN KEY ("sponsorId") REFERENCES public."Consultant"(id) ON UPDATE CASCADE ON DELETE SET NULL;

ALTER TABLE ONLY public."DeliveryEvent"
    ADD CONSTRAINT "DeliveryEvent_livreurId_fkey" FOREIGN KEY ("livreurId") REFERENCES public."Livreur"(id) ON UPDATE CASCADE ON DELETE SET NULL;

ALTER TABLE ONLY public."DeliveryEvent"
    ADD CONSTRAINT "DeliveryEvent_orderId_fkey" FOREIGN KEY ("orderId") REFERENCES public."Order"(id) ON UPDATE CASCADE ON DELETE CASCADE;

ALTER TABLE ONLY public."FastStartBonus"
    ADD CONSTRAINT "FastStartBonus_sponsorId_fkey" FOREIGN KEY ("sponsorId") REFERENCES public."Consultant"(id) ON UPDATE CASCADE ON DELETE RESTRICT;

ALTER TABLE ONLY public."FastStartBonus"
    ADD CONSTRAINT "FastStartBonus_sponsoreeId_fkey" FOREIGN KEY ("sponsoreeId") REFERENCES public."Consultant"(id) ON UPDATE CASCADE ON DELETE RESTRICT;

ALTER TABLE ONLY public."GoodsCreditDeduction"
    ADD CONSTRAINT "GoodsCreditDeduction_creditId_fkey" FOREIGN KEY ("creditId") REFERENCES public."GoodsCredit"(id) ON UPDATE CASCADE ON DELETE CASCADE;

ALTER TABLE ONLY public."GoodsCredit"
    ADD CONSTRAINT "GoodsCredit_consultantId_fkey" FOREIGN KEY ("consultantId") REFERENCES public."Consultant"(id) ON UPDATE CASCADE ON DELETE CASCADE;

ALTER TABLE ONLY public."GroupDealParticipant"
    ADD CONSTRAINT "GroupDealParticipant_dealId_fkey" FOREIGN KEY ("dealId") REFERENCES public."GroupDeal"(id) ON DELETE CASCADE;

ALTER TABLE ONLY public."GroupDeal"
    ADD CONSTRAINT "GroupDeal_consultantId_fkey" FOREIGN KEY ("consultantId") REFERENCES public."Consultant"(id) ON DELETE SET NULL;

ALTER TABLE ONLY public."GroupDeal"
    ADD CONSTRAINT "GroupDeal_productId_fkey" FOREIGN KEY ("productId") REFERENCES public."Product"(id) ON DELETE CASCADE;

ALTER TABLE ONLY public."LivreurDocument"
    ADD CONSTRAINT "LivreurDocument_livreurId_fkey" FOREIGN KEY ("livreurId") REFERENCES public."Livreur"(id) ON DELETE CASCADE;

ALTER TABLE ONLY public."LivreurEarning"
    ADD CONSTRAINT "LivreurEarning_livreurId_fkey" FOREIGN KEY ("livreurId") REFERENCES public."Livreur"(id) ON UPDATE CASCADE ON DELETE CASCADE;

ALTER TABLE ONLY public."LivreurEarning"
    ADD CONSTRAINT "LivreurEarning_orderId_fkey" FOREIGN KEY ("orderId") REFERENCES public."Order"(id) ON UPDATE CASCADE ON DELETE CASCADE;

ALTER TABLE ONLY public."LivreurPing"
    ADD CONSTRAINT "LivreurPing_livreurId_fkey" FOREIGN KEY ("livreurId") REFERENCES public."Livreur"(id) ON DELETE CASCADE;

ALTER TABLE ONLY public."LoyaltyEvent"
    ADD CONSTRAINT "LoyaltyEvent_accountId_fkey" FOREIGN KEY ("accountId") REFERENCES public."LoyaltyAccount"(id) ON UPDATE CASCADE ON DELETE CASCADE;

ALTER TABLE ONLY public."MonthlyTarget"
    ADD CONSTRAINT "MonthlyTarget_consultantId_fkey" FOREIGN KEY ("consultantId") REFERENCES public."Consultant"(id) ON UPDATE CASCADE ON DELETE CASCADE;

ALTER TABLE ONLY public."Notification"
    ADD CONSTRAINT "Notification_orderId_fkey" FOREIGN KEY ("orderId") REFERENCES public."Order"(id) ON UPDATE CASCADE ON DELETE SET NULL;

ALTER TABLE ONLY public."Notification"
    ADD CONSTRAINT "Notification_userId_fkey" FOREIGN KEY ("userId") REFERENCES public."User"(id) ON UPDATE CASCADE ON DELETE CASCADE;

ALTER TABLE ONLY public."OrderItemChange"
    ADD CONSTRAINT "OrderItemChange_orderId_fkey" FOREIGN KEY ("orderId") REFERENCES public."Order"(id) ON UPDATE CASCADE ON DELETE CASCADE;

ALTER TABLE ONLY public."OrderItem"
    ADD CONSTRAINT "OrderItem_orderId_fkey" FOREIGN KEY ("orderId") REFERENCES public."Order"(id) ON UPDATE CASCADE ON DELETE CASCADE;

ALTER TABLE ONLY public."OrderItem"
    ADD CONSTRAINT "OrderItem_productId_fkey" FOREIGN KEY ("productId") REFERENCES public."Product"(id) ON UPDATE CASCADE ON DELETE SET NULL;

ALTER TABLE ONLY public."OrderItem"
    ADD CONSTRAINT "OrderItem_variantId_fkey" FOREIGN KEY ("variantId") REFERENCES public."ProductVariant"(id) ON UPDATE CASCADE ON DELETE SET NULL;

ALTER TABLE ONLY public."OrderStatusHistory"
    ADD CONSTRAINT "OrderStatusHistory_orderId_fkey" FOREIGN KEY ("orderId") REFERENCES public."Order"(id) ON UPDATE CASCADE ON DELETE CASCADE;

ALTER TABLE ONLY public."Order"
    ADD CONSTRAINT "Order_consultantId_fkey" FOREIGN KEY ("consultantId") REFERENCES public."Consultant"(id) ON UPDATE CASCADE ON DELETE SET NULL;

ALTER TABLE ONLY public."Order"
    ADD CONSTRAINT "Order_couponId_fkey" FOREIGN KEY ("couponId") REFERENCES public."Coupon"(id) ON UPDATE CASCADE ON DELETE SET NULL;

ALTER TABLE ONLY public."Order"
    ADD CONSTRAINT "Order_customerId_fkey" FOREIGN KEY ("customerId") REFERENCES public."Customer"(id) ON UPDATE CASCADE ON DELETE SET NULL;

ALTER TABLE ONLY public."Order"
    ADD CONSTRAINT "Order_deliveryZoneId_fkey" FOREIGN KEY ("deliveryZoneId") REFERENCES public."DeliveryZone"(id) ON UPDATE CASCADE ON DELETE SET NULL;

ALTER TABLE ONLY public."Order"
    ADD CONSTRAINT "Order_livreurId_fkey" FOREIGN KEY ("livreurId") REFERENCES public."Livreur"(id) ON UPDATE CASCADE ON DELETE SET NULL;

ALTER TABLE ONLY public."PasswordResetToken"
    ADD CONSTRAINT "PasswordResetToken_userId_fkey" FOREIGN KEY ("userId") REFERENCES public."User"(id) ON UPDATE CASCADE ON DELETE CASCADE;

ALTER TABLE ONLY public."Payout"
    ADD CONSTRAINT "Payout_consultantId_fkey" FOREIGN KEY ("consultantId") REFERENCES public."Consultant"(id) ON UPDATE CASCADE ON DELETE CASCADE;

ALTER TABLE ONLY public."ProductVariant"
    ADD CONSTRAINT "ProductVariant_productId_fkey" FOREIGN KEY ("productId") REFERENCES public."Product"(id) ON UPDATE CASCADE ON DELETE CASCADE;

ALTER TABLE ONLY public."PromoCode"
    ADD CONSTRAINT "PromoCode_consultantId_fkey" FOREIGN KEY ("consultantId") REFERENCES public."Consultant"(id) ON UPDATE CASCADE ON DELETE RESTRICT;

ALTER TABLE ONLY public."ProtocolSignature"
    ADD CONSTRAINT "ProtocolSignature_applicationId_fkey" FOREIGN KEY ("applicationId") REFERENCES public."ConsultantApplication"(id) ON UPDATE CASCADE ON DELETE SET NULL;

ALTER TABLE ONLY public."Referral"
    ADD CONSTRAINT "Referral_referrerId_fkey" FOREIGN KEY ("referrerId") REFERENCES public."Consultant"(id) ON UPDATE CASCADE ON DELETE SET NULL;

ALTER TABLE ONLY public."Referral"
    ADD CONSTRAINT "Referral_usedById_fkey" FOREIGN KEY ("usedById") REFERENCES public."Customer"(id) ON UPDATE CASCADE ON DELETE SET NULL;

ALTER TABLE ONLY public."Return"
    ADD CONSTRAINT "Return_orderId_fkey" FOREIGN KEY ("orderId") REFERENCES public."Order"(id) ON UPDATE CASCADE ON DELETE CASCADE;

ALTER TABLE ONLY public."Review"
    ADD CONSTRAINT "Review_productId_fkey" FOREIGN KEY ("productId") REFERENCES public."Product"(id) ON UPDATE CASCADE ON DELETE CASCADE;

ALTER TABLE ONLY public."ShopEvent"
    ADD CONSTRAINT "ShopEvent_consultantId_fkey" FOREIGN KEY ("consultantId") REFERENCES public."Consultant"(id) ON DELETE CASCADE;

ALTER TABLE ONLY public."StockMovement"
    ADD CONSTRAINT "StockMovement_productId_fkey" FOREIGN KEY ("productId") REFERENCES public."Product"(id) ON UPDATE CASCADE ON DELETE CASCADE;

ALTER TABLE ONLY public."StockMovement"
    ADD CONSTRAINT "StockMovement_userId_fkey" FOREIGN KEY ("userId") REFERENCES public."User"(id) ON UPDATE CASCADE ON DELETE SET NULL;

ALTER TABLE ONLY public."StockMovement"
    ADD CONSTRAINT "StockMovement_variantId_fkey" FOREIGN KEY ("variantId") REFERENCES public."ProductVariant"(id) ON UPDATE CASCADE ON DELETE SET NULL;

ALTER TABLE ONLY public."User"
    ADD CONSTRAINT "User_consultantId_fkey" FOREIGN KEY ("consultantId") REFERENCES public."Consultant"(id) ON UPDATE CASCADE ON DELETE SET NULL;

ALTER TABLE ONLY public."User"
    ADD CONSTRAINT "User_customerId_fkey" FOREIGN KEY ("customerId") REFERENCES public."Customer"(id) ON UPDATE CASCADE ON DELETE SET NULL;

ALTER TABLE ONLY public."User"
    ADD CONSTRAINT "User_livreurId_fkey" FOREIGN KEY ("livreurId") REFERENCES public."Livreur"(id) ON UPDATE CASCADE ON DELETE SET NULL;

ALTER TABLE ONLY public."User"
    ADD CONSTRAINT "User_profileId_fkey" FOREIGN KEY ("profileId") REFERENCES public."AccessProfile"(id) ON UPDATE CASCADE ON DELETE SET NULL;

ALTER TABLE ONLY public."WishlistItem"
    ADD CONSTRAINT "WishlistItem_productId_fkey" FOREIGN KEY ("productId") REFERENCES public."Product"(id) ON UPDATE CASCADE ON DELETE CASCADE;


-- Lien personnel des revendeurs (/c/<slug>) : présent dans schema.prisma, absent des anciennes migrations.
ALTER TABLE "Consultant" ADD COLUMN IF NOT EXISTS "slug" TEXT;
CREATE UNIQUE INDEX IF NOT EXISTS "Consultant_slug_key" ON "Consultant"("slug");
