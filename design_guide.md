# Ringle AI Tutor Design Guide

## 1. Design Philosophy
- **Clean & Professional**: Focus on readability and clear hierarchy suitable for a learning environment.
- **Premium Feel**: Use subtle shadows, rounded corners, and a refined color palette.
- **AI-Native**: Emphasize AI interaction points with distinct visuals (waveforms, sparkle icons).
- **Responsive**: Ensure consistency across mobile (Chat interface) and desktop (Pricing view) contexts.

## 2. Color Palette

### Primary Colors
- **Ringle Purple**: `#5A42EE` (Approximate) - Used for Primary Buttons, Active States, Microphone, Headers.
- **Ringle Light Purple**: `#EBE8FF` (Approximate) - Used for backgrounds of selected items, tags, or headers.

### Secondary Colors
- **Discount Red**: `#FF4D4F` - Used for discount percentages (e.g., "73%").
- **Badge Blue**: `#E6F7FF` (Background), `#1890FF` (Text) - Used for "인기", "추가 할인" badges.

### Neutral Colors
- **Black/Dark Grey**: `#333333` - Main text, Headings.
- **Medium Grey**: `#666666` - Subtitles, descriptions, translation text.
- **Light Grey**: `#F5F5F5` - Backgrounds, Borders.
- **White**: `#FFFFFF` - Card backgrounds, specialized surfaces.

## 3. Typography

### Font Family
- **Primary**: Sans-serif (e.g., Pretendard, Inter, or system default) - Clean, modern, legible.

### Styles
- **Display/Price**: Bold/Heavy weights for pricing (e.g., "219,000원").
- **Headings**: Semi-bold for section titles ("프리미엄 플러스", "자기소개하기").
- **Body**: Regular weight for chat messages and descriptions.
- **Labels**: Medium weight for buttons and badges.

## 4. Components & UI Elements

### Buttons
1.  **Primary Button**:
    *   Background: Ringle Purple (`#5A42EE`)
    *   Text: White
    *   Radius: Rounded (approx. 8px - 12px)
    *   Usage: "구매", "답변 완료", "대화 시작하기".
2.  **Secondary/Outline Button**:
    *   Background: White
    *   Border: 1px Ringle Purple (`#5A42EE`)
    *   Text: Ringle Purple
    *   Usage: "구매" (Basic tier), "취소".
3.  **Text/Action Button**:
    *   Background: Transparent or Light Grey
    *   Text: Grey or Dark Grey
    *   Icon: Included (e.g., Sparkles for "예시 답변 보기").
    *   Usage: "한글 번역 숨기기", "예시 답변 보기".

### Pricing Cards
- **Container**: White background, weak shadow, rounded corners.
- **Header**: Badge area (top left), Title (Preimum Plus/Basic).
- **Pricing**:
    *   Discount: Red text.
    *   Original Price: Grey, strikethrough.
    *   Final Price: Large, Bold, Black.
- **Features List**: Icon + Text rows.
- **Layout**: Vertical stack.

### Chat Interface
- **Bubble (AI)**:
    *   Background: White with border or very light grey.
    *   Text: Black.
    *   Alignment: Left.
- **Bubble (User)**:
    *   Background: Light Grey (`#F0F0F0`) or similar neutral.
    *   Text: Black.
    *   Alignment: Right.
- **Translation**: Shown below the main message in smaller, grey text.
- **Waveform**: Visual feedback for voice recording (Blue/Purple vertical bars).

### Icons
- **Megaphone**: Purple, featured in "자기소개하기" intro.
- **Microphone**: Large circular button, purple background, white icon.
- **Sparkles**: "예시 답변 보기" indication.
- **Audio Play**: Circular play button for listening to AI/User audio.

## 5. Layout & Spacing
- **Margins**: Generous whitespace between sections.
- **Padding**:
    *   Cards: ~24px internal padding.
    *   Chat Bubbles: ~12px-16px.
- **Alignment**: Center alignment for empty states/intro screens; Left/Right for chat flow.

## 6. Implementation Notes (from PRD)
- **Status Indicators**:
    *   Active/Recording: Waveform animation.
    *   Loading/Processing: Spinner or "Thinking" state.
- **Feedback**:
    *   Text-to-Speech (TTS) availability should be clear (Play buttons).
    *   Speech-to-Text (STT) results shown in real-time or immediately after processing.
