import 'package:get/get.dart';

class AppTranslations extends Translations {
  @override
  Map<String, Map<String, String>> get keys => {
    'vi_VN': {
      'chat_send_file': 'Gửi file',
      'chat_send_video': 'Gửi video',
      'chat_video_gallery': 'Chọn từ thư viện video',
      'chat_choose_from_files': 'Chọn từ ứng dụng Tệp',
      'chat_choose_all_files': 'Tất cả tệp (Adobe, định dạng khác)',
      'chat_remove_attachment_first':
          'Vui lòng bỏ tệp hoặc ảnh đang chọn trước.',
      'chat_attachment_format_error': 'Định dạng tệp không được hỗ trợ.',
      'chat_file_size_error': 'File không được vượt quá 20 MB.',
      'chat_video_size_error': 'Video không được vượt quá 50 MB.',
      'chat_attachment_empty': 'Tệp rỗng hoặc không thể đọc.',
      'chat_caption_too_long': 'Chú thích không được vượt quá 20.000 ký tự.',
      'chat_attachment_unavailable': 'Tệp không còn khả dụng.',
      'chat_pick_failed': 'Không thể chọn tệp. Vui lòng thử lại.',
      'chat_upload_failed': 'Không thể gửi tệp. Bạn có thể gửi lại.',
      'chat_upload_too_large':
          'Máy chủ từ chối dung lượng tải lên. Vui lòng thử tệp nhỏ hơn.',
      'chat_access_denied': 'Bạn không còn quyền truy cập đoạn chat này.',
      'chat_no_file_app': 'Thiết bị chưa có ứng dụng phù hợp để mở tệp này.',
      'chat_open_failed': 'Không thể mở tệp này.',
      'chat_download_failed': 'Không thể tải tệp. Vui lòng thử lại.',
      'chat_downloading': 'Đang tải xuống…',
      'chat_watch_video': 'Xem video',
      'chat_open_file': 'Tải và mở file',
      'chat_uploading': 'Đang gửi',
      'chat_retry': 'Gửi lại',
      'chat_discard': 'Bỏ tin',
      'chat_video_playback_failed':
          'Không thể phát video. Định dạng có thể không được hỗ trợ hoặc tệp không còn khả dụng.',
      'chat_pause': 'Tạm dừng',
      'chat_play': 'Phát',
      'chat_open_external': 'Tải và mở bằng ứng dụng khác',
      'cancel_book_show_not_allowed':
          'Đơn này không còn ở trạng thái chờ, không thể hủy.',
      //choose your side screen
      'title_choose_your_side': 'Bạn là khách hàng hay \nnhà cung cấp dịch vụ?',

      // introduction screen
      'client_step_1_intro': 'Sự kiện khó? Có Sự Kiện Tốt!',
      'client_step_2_intro': 'Bất cứ việc gì, bất cứ nơi đâu',
      'client_step_3_intro': 'Sự kiện lớn nhỏ? Dò đối tác ngay!',

      'partner_step_1_intro': 'Việc có liền tay, kết giao nhanh chóng',
      'partner_step_2_intro': 'Công việc linh động, cộng với mọi nơi',
      'partner_step_3_intro': 'Hỗ trợ liền kề, nâng cao tay nghề',

      //login screen
      'welcome_back': 'Chào mừng trở lại!',
      'login_subtitle': 'Đăng nhập để tiếp tục hành trình của bạn.',
      'or': 'Hoặc',

      'username': 'Tên đăng nhập',
      'username_hint': 'Gmail hoặc số điện thoại',
      'username_invalid': 'Vui lòng nhập tên đăng nhập.',

      'password': 'Mật khẩu',
      'password_hint': '********',
      'password_invalid': 'Mật khẩu phải có ít nhất 8 ký tự.',

      'google_login': 'Đăng nhập với Google',
      'apple_login': 'Đăng nhập với Apple',
      'apple_login_not_ready': 'Đăng nhập Apple chưa được cấu hình.',
      'logging_loading': 'Đang đăng nhập...',
      'terms_of_use': 'Điều khoản sử dụng',
      'terms_acceptance_text': 'Tôi đồng ý với ',
      'terms_acceptance_required':
          'Vui lòng đồng ý với Điều khoản sử dụng và Chính sách bảo mật để tiếp tục.',
      'terms_zero_tolerance_notice':
          'Tôi hiểu rằng ứng dụng không chấp nhận nội dung phản cảm hoặc hành vi lạm dụng dưới mọi hình thức.',
      'terms_prompt_title': 'Đồng ý điều khoản?',
      'terms_prompt_message':
          'Bạn cần đồng ý với Điều khoản sử dụng và Chính sách bảo mật để tiếp tục. Bằng cách nhấn đồng ý, nghĩa là bạn đồng ý với Điều khoản sử dụng và Chính sách bảo mật của chúng tôi.',
      'terms_prompt_accept': 'Đồng ý',

      //forgot password screen
      'forgot_password': 'Quên mật khẩu',
      'forgot_password_subtitle':
          'Hãy chọn phương thức bạn muốn dùng để lấy lại mật khẩu của mình.',
      'fp_method_phone': 'Qua Zalo OTP',
      'fp_method_phone_subtitle': 'Gửi mã OTP đến số điện thoại của bạn',
      'fp_method_email': 'Qua Email',
      'fp_method_email_subtitle':
          'Gửi liên kết đặt lại mật khẩu đến địa chỉ email của bạn',
      'fp_enter_phone_title': 'Nhập số điện thoại của bạn',
      'fp_enter_phone_subtitle':
          'Chúng tôi sẽ gửi mã OTP đến số điện thoại của bạn để đặt lại mật khẩu.',
      'fp_enter_email_title': 'Nhập địa chỉ email của bạn',
      'fp_enter_email_subtitle':
          'Chúng tôi sẽ gửi liên kết đặt lại mật khẩu đến địa chỉ email của bạn.',
      'fp_send_otp': 'Gửi mã OTP',
      'fp_send_reset_email': 'Gửi liên kết đặt lại mật khẩu',
      'fp_otp_title': 'Nhập mã OTP',
      'fp_otp_subtitle':
          'Chúng tôi đã gửi mã OTP đến số Zalo của bạn. Vui lòng nhập mã để đặt lại mật khẩu.',
      'fp_email_sent_title': 'Email đã được gửi',
      'fp_email_sent_subtitle':
          'Chúng tôi đã gửi liên kết đặt lại mật khẩu đến địa chỉ email của bạn.',
      'fp_email_sent_card_title': 'Email đã được gửi',
      'fp_email_spam_hint':
          'Hãy kiểm tra hộp thư rác nếu bạn không thấy email trong hộp thư đến.',
      'fp_back_to_login': 'Quay lại đăng nhập',
      'fp_resend_email': 'Gửi lại email',
      'fp_new_password_title': 'Đặt mật khẩu mới',
      'fp_new_password_subtitle': 'Nhập mật khẩu mới cho tài khoản của bạn.',
      'fp_confirm_new_password': 'Xác nhận mật khẩu mới',

      'fp_user_not_found':
          'Không tìm thấy người dùng với thông tin đã cung cấp.',
      'fp_invalid_token':
          'Token không hợp lệ hoặc đã hết hạn. Vui lòng thử lại từ đầu.',

      'passwords_do_not_match': 'Mật khẩu không khớp.',
      'fp_reset_password_success':
          'Mật khẩu đã được đặt lại thành công! Bạn có thể đăng nhập với mật khẩu mới.',

      'resetting_password': 'Đang đặt lại mật khẩu...',

      //register screen
      'create_account': 'Tạo tài khoản',
      'register_subtitle':
          'Điền thông tin để bắt đầu hành trình cùng chúng tôi.',
      'full_name': 'Họ và tên',
      'name_hint': 'Nhập họ và tên đầy đủ',
      'name_required': 'Vui lòng nhập họ và tên.',
      'email_address': 'Địa chỉ email',
      'email_hint': 'email@vídụ.com',
      'email_required': 'Vui lòng nhập địa chỉ email.',
      'phone_number': 'Số điện thoại',
      'phone_hint': '0987654321',
      'identity_card_number': 'Số CCCD',
      'cccd_hint': 'Nhập số CCCD của bạn',
      'password_confirmation': 'Xác nhận mật khẩu',
      'password_confirmation_hint': 'Nhập lại mật khẩu',
      'password_mismatch_error': 'Mật khẩu không khớp.',
      'password_rule_min_length': 'Mật khẩu phải có ít nhất 12 ký tự.',
      'password_rule_letters': 'Mật khẩu phải chứa ít nhất một chữ cái.',
      'password_rule_mixed_case': 'Mật khẩu phải có cả chữ hoa và chữ thường.',
      'password_rule_numbers': 'Mật khẩu phải chứa ít nhất một chữ số.',
      'password_rule_symbols': 'Mật khẩu phải chứa ít nhất một ký tự đặc biệt.',
      'PASSWORD_COMPROMISED':
          'Mật khẩu này đã xuất hiện trong các vụ rò rỉ dữ liệu. Vui lòng chọn mật khẩu khác.',
      'MIN_LENGTH_NOT_MET': 'Mật khẩu phải có ít nhất 12 ký tự.',
      'MISSING_LETTERS': 'Mật khẩu phải chứa ít nhất một chữ cái.',
      'MISSING_MIXED_CASE': 'Mật khẩu phải có cả chữ hoa và chữ thường.',
      'MISSING_NUMBERS': 'Mật khẩu phải chứa ít nhất một chữ số.',
      'MISSING_SYMBOLS': 'Mật khẩu phải chứa ít nhất một ký tự đặc biệt.',
      'PASSWORD_CONFIRMATION_MISMATCH': 'Mật khẩu xác nhận không khớp.',
      'search': 'Tìm kiếm...',
      'province_city': 'Tỉnh thành',
      'select_province_hint': 'Chọn Khu vực hoạt động của bạn...',
      'ward_district': 'Phường, Huyện',
      'select_ward_hint': 'Chọn xã, phường...',
      'creating_account_loading': 'Đang tạo tài khoản...',
      'create_account_btn': 'Tạo tài khoản',
      'name_invalid': 'Vui lòng nhập họ và tên.',
      'email_invalid': 'Vui lòng nhập email hợp lệ.',
      'phone_invalid': 'Vui lòng nhập số điện thoại hợp lệ.',
      'cccd_invalid': 'Vui lòng nhập số CCCD hợp lệ.',
      'register_successful': 'Đăng ký thành công!',
      'please_select_location': 'Vui lòng chọn khu vực của bạn.',
      'failed_to_load_provinces': 'Không thể tải danh sách tỉnh thành.',
      'failed_to_load_wards': 'Không thể tải danh sách quận huyện.',
      'notifications': 'Thông báo',
      'no_notifications': 'Chưa có thông báo nào',
      'conversations': 'Trò chuyện',
      'orders': 'Đơn hàng',

      // verify screen
      'verify_account_title': 'Xác thực tài khoản',
      'verify_account_subtitle':
          'Chọn phương thức bạn muốn dùng để xác thực tài khoản.',
      'verify_via_email': 'Xác thực qua Email',
      'verify_via_zalo': 'Xác thực qua Zalo',
      'verify_zalo_subtitle': 'Gửi mã OTP đến @phone',
      'verify_email_title': 'Xác thực Email',
      'verify_phone_title': 'Xác thực Số điện thoại',
      'verify_email_otp_subtitle':
          'Chúng tôi đã gửi mã OTP đến địa chỉ email của bạn. Vui lòng nhập mã để xác thực.',
      'verify_phone_otp_subtitle':
          'Chúng tôi đã gửi mã OTP qua tin nhắn Zalo đến số điện thoại của bạn. Vui lòng nhập mã để xác thực.',
      'enter_otp': 'Nhập mã OTP',
      'continue_btn': 'Tiếp tục',
      'verify_btn': 'Xác thực',
      'verifying': 'Đang xác thực...',
      'resend_otp': 'Gửi lại mã OTP',
      'back_to_method': 'Quay lại chọn phương thức',
      'otp_invalid': 'Vui lòng nhập đúng mã OTP 6 số.',
      'verify_success': 'Xác thực thành công!',
      'otp_sent': 'Mã OTP đã được gửi.',
      'otp_resent': 'Đã gửi lại mã OTP.',
      'account_unverified':
          'Tài khoản chưa được xác thực. Vui lòng bắt đầu xác thực để tiếp tục.',
      'otp_cooldown':
          'Vui lòng đợi trước khi yêu cầu mã OTP mới. (@seconds giây còn lại)',
      'otp_max_attempts':
          'Đã quá số lần thử. Vui lòng đợi và thử lại sau @hours giờ.',
      'resend_otp_cooldown': 'Bạn có thể yêu cầu mã OTP mới sau @seconds giây.',
      'email_sent':
          'Đã gửi email xác thực. Hãy kiểm tra hộp thư rác nếu bạn không thấy email trong hộp thư đến.',
      'check_verification_button': 'Kiểm tra trạng thái xác thực',
      'email_not_verified':
          'Email chưa được xác thực. Vui lòng kiểm tra email của bạn và làm theo hướng dẫn để xác thực.',

      //search hints
      'search_hint_1': 'Bạn đang tìm dịch vụ gì?',
      'search_hint_2': 'Bạn cần gì cho sự kiện của mình?',
      'search_hint_3': 'Đang có nhu cầu tổ chức sự kiện?',

      //guest
      'dont_have_account': 'Không có tài khoản sự kiện tốt?',
      'partner_register_now': 'Đăng ký để bắt đầu làm việc ngay hôm nay!',
      'customer_register_now': 'Đăng ký để trải nghiệm dịch vụ ngay hôm nay!',
      'register_now': 'Đăng ký ngay',
      'become_partner': 'Trở thành đối tác',
      'no_blogs': 'Chưa có bài viết nào',
      'guest_intro_title': 'Đặt show biểu diễn chỉ với một cú nhấp',
      'guest_intro_description':
          'Tìm hiểu cách chúng tôi kết nối chú hề, MC, ảo thuật gia, workshop và mascot cho mọi sự kiện trong 30 giây.',

      //partner home
      'quick_actions': 'Truy cập nhanh',
      'view_details': 'Xem chi tiết',
      'order_status': 'Trạng thái đơn hàng',
      'waiting_client_confirm': 'Chờ chốt',
      'support_center': 'Hỗ Trợ',
      'support_banner_subtitle': 'Nhắn tin, gọi điện và kết nối với chúng tôi',
      'support_chat': 'Nhắn tin',
      'support_call': 'Gọi điện',
      'social_networks': 'Mạng xã hội',
      'social_community': 'Cộng đồng Sự Kiện Tốt',
      'cannot_open_link': 'Không thể mở liên kết',
      'new_rate': '@rates Đánh giá mới',
      'from_clients': 'từ khách hàng',

      // client home
      'rent_product': 'Thiết bị sự kiện',
      'file_product': 'File thiết kế',
      'blog': 'Bài viết',
      'news_and_blogs': 'Địa điểm sự kiện',
      'see_more': 'Xem thêm',
      'partner_search': 'Tìm kiếm nhân sự đối tác',
      'popular_services': 'Dịch vụ phổ biến',
      'view_all': 'Xem tất cả',

      // client partner detail
      'contact': 'Liên hệ',
      'support': 'Hỗ trợ tư vấn',
      'contact_via': 'Chọn cách liên hệ',
      'call_hotline': 'Gọi điện hotline',
      'open_zalo': 'Nhắn tin qua Zalo',
      'no_contact_info': 'Hiện chưa có thông tin liên hệ',
      'rent': 'Thuê ngay',
      'book_now': 'Đặt lịch ngay',
      'main_info': 'Thông tin chính',
      'type': 'Loại',
      'field': 'Lĩnh vực',
      'partner_type': 'Loại đối tác',
      'rate': 'Đánh giá',
      'rate_count': '@rate đánh giá',
      'detailed_info': 'Chi tiết',
      'and': 'và',
      'about_the': 'về',
      'service': 'dịch vụ',
      'reference_price': 'Giá tham khảo',
      'contact_to_get_detail_and_best_deal':
          'Liên hệ để nhận báo giá chi tiết và ưu đãi tốt nhất.',
      'partner_trustworthy': 'Đối tác uy tín, đã được xác minh.',
      'partner_professional': 'Phục vụ chuyên nghiệp, tận tâm.',
      'partner_competitive': 'Giá cả cạnh tranh, minh bạch.',

      // client booking
      'booking_title': 'Đặt show',
      'booking_subtitle': 'Vui lòng điền thông tin để đặt show của bạn.',
      'booking_start_time': 'Thời gian bắt đầu',
      'booking_end_time': 'Thời gian kết thúc',
      'booking_time_placeholder': 'hh:mm',
      'booking_event_date': 'Ngày tổ chức sự kiện',
      'booking_date_placeholder': 'dd/mm/yyyy',
      'booking_event_type': 'Nội dung sự kiện',
      'booking_event_type_placeholder': 'Chọn nội dung sự kiện',
      'booking_event_custom': 'Nội dung sự kiện (Tùy chọn)',
      'booking_event_custom_placeholder': 'VD: Tổ chức thăm lăng bác',
      'booking_note_optional': 'Ghi chú bổ sung (Tùy chọn)',
      'booking_note_placeholder':
          'VD: Cần người mặc đồng phục có tông màu vàng',
      'booking_location': 'Địa điểm tổ chức',
      'booking_location_ward': 'Phường/Xã',
      'booking_select_province': 'Chọn tỉnh/thành',
      'booking_select_ward': 'Chọn phường/xã',
      'booking_address_detail': 'Địa chỉ chi tiết',
      'booking_address_placeholder': 'Số nhà, đường...',
      'booking_back': 'Quay lại',
      'booking_submit': 'Tìm nhân sự',
      'booking_submit_notice_title_prefix': 'THÔNG TIN ',
      'booking_submit_notice_title_primary': 'BẠN CẦN BIẾT',
      'booking_submit_notice_platform_title':
          'NỀN TẢNG KẾT NỐI NHÂN SỰ SỰ KIỆN',
      'booking_submit_notice_platform_content':
          'Sự Kiện Tốt là nền tảng công nghệ kết nối khách hàng với nhân sự sự kiện độc lập, không trực tiếp cung cấp dịch vụ.',
      'booking_submit_notice_confirm_title': 'XÁC NHẬN NỘI DUNG & NHÂN SỰ',
      'booking_submit_notice_confirm_content':
          'Để đảm bảo quyền lợi, vui lòng xác nhận kỹ nội dung công việc, giá dịch vụ, hình ảnh/video nhân sự, thời gian, địa điểm và các yêu cầu trước - sau khi thực hiện.',
      'booking_submit_notice_agreement_title':
          'THỎA THUẬN TRỰC TIẾP TRÊN ỨNG DỤNG',
      'booking_submit_notice_agreement_content':
          'Mọi thỏa thuận về nội dung công việc, thời gian, chi phí, được trao đổi trực tiếp giữa bạn và nhân sự.',
      'booking_submit_notice_support_title': 'HỖ TRỢ KHI CÓ SỰ CỐ',
      'booking_submit_notice_support_content':
          'Sự Kiện Tốt chỉ áp dụng chính sách hỗ trợ cho nội dung công việc và giá dịch vụ ghi nhận trên ứng dụng.',
      'booking_submit_notice_note':
          'Lưu ý: Nếu tiếp tục tìm nhân sự, đồng nghĩa người dùng đã đọc và đồng ý với nội dung trên.',
      'booking_submit_notice_closing':
          'Cảm ơn bạn đã tin tưởng lựa chọn Sự Kiện Tốt, chúc bạn có một chương trình thành công & trọn vẹn!',
      'booking_submit_notice_confirm_button': 'ĐỒNG Ý & TÌM NHÂN SỰ',
      'booking_submitted_notice_title':
          'Sự Kiện Tốt đã gửi yêu cầu của bạn đến nhân sự phù hợp',
      'booking_submitted_notice_content':
          'Nhân sự trong khu vực sẽ kiểm tra lịch, địa điểm và nội dung chương trình để gửi báo giá phù hợp nhất.',
      'booking_submitted_notice_subtitle':
          'Quý khách vui lòng chờ phản hồi trong ít phút.',
      'booking_submitted_notice_button': 'Đã hiểu',
      'booking_success': 'Đặt lịch thành công!',
      'booking_status_unknown':
          'Chưa xác nhận được đơn đã tạo hay chưa. Vui lòng kiểm tra danh sách đơn trước khi đặt lại.',
      'please_wait': 'Vui lòng chờ...',
      'event_type_custom': 'Khác',
      'event_type_wedding': 'Tiệc cưới',
      'event_type_conference': 'Hội nghị',
      'event_type_birthday': 'Sinh nhật',
      'booking_stage_time_title': 'Chọn thời gian',
      'booking_stage_time_subtitle':
          'Chọn giờ bắt đầu, kết thúc và ngày tổ chức.',
      'booking_stage_event_title': 'Nội dung sự kiện',
      'booking_stage_event_subtitle':
          'Cho biết nội dung hoặc ghi chú cần thiết.',
      'booking_stage_accessories_title': 'Chọn phụ kiện',
      'booking_stage_accessories_subtitle':
          'Chọn các phụ kiện bạn cần cho sự kiện (không bắt buộc).',
      'booking_accessories_fee_notice':
          'Yêu cầu thêm phụ kiện có thể có phụ phí.',
      'booking_accessories_empty':
          'Danh mục này hiện chưa có phụ kiện để lựa chọn.',
      'accessories': 'Phụ kiện',
      'booking_requires_invoice': 'Có xuất hóa đơn?',
      'booking_requires_invoice_subtitle':
          'Chọn nếu bạn cần đối tác xuất hóa đơn cho đơn này.',
      'requires_invoice': 'Xuất hóa đơn',
      'invoice_required': 'Có xuất hóa đơn',
      'invoice_not_required': 'Không xuất hóa đơn',
      'yes': 'Có',
      'no': 'Không',
      'booking_stage_location_title': 'Địa điểm tổ chức',
      'booking_stage_location_subtitle':
          'Chọn khu vực và nhập địa chỉ chi tiết.',
      'booking_stage_photo_title': 'Ảnh đính kèm (Không bắt buộc)',
      'booking_stage_photo_subtitle':
          'Tùy chọn: thêm tối đa 5 ảnh tham khảo để đối tác hiểu rõ hơn mong muốn của bạn.',
      'booking_stage_photo_subtitle_2':
          'Bạn có thể bỏ qua bước này. Hỗ trợ JPEG, PNG, JPG, WEBP và tối đa 20MB mỗi ảnh.',
      'booking_stage_photo_cannot_select':
          'Không thể chọn ảnh. Vui lòng thử lại.',
      'booking_stage_photo_empty': 'Chưa thêm ảnh',
      'booking_stage_photo_empty_subtitle':
          'Ảnh chỉ giúp mô tả yêu cầu rõ hơn, không bắt buộc để đặt show.',
      'booking_stage_photo_selected_count': '@count/@max ảnh đã chọn',
      'booking_stage_photo_full': 'Đã đủ ảnh',
      'booking_stage_photo_max_error':
          'Bạn chỉ có thể thêm tối đa 5 ảnh yêu cầu.',
      'booking_stage_photo_max_notice': 'Chỉ nhận tối đa 5 ảnh yêu cầu.',
      'start_over': 'Bắt đầu lại',

      // client order
      'my_orders': 'Đơn hàng của tôi',
      'event_orders': 'Đơn sự kiện',
      'asset_orders': 'File đã mua',

      // Event Orders - Tabs
      'current_orders': 'Đơn hiện tại',
      'history': 'Lịch sử',

      // Event Orders - Status
      'status_pending': 'Đang chờ',
      'status_confirmed': 'Đã chốt',
      'status_in_job': 'Đã đến nơi',
      'status_completed': 'Hoàn thành',
      'status_cancelled': 'Đã hủy',

      // Event Orders - Filters
      'search_orders': 'Tìm kiếm đơn hàng: PB0123, Chú hề, ghi chú...',
      'sort_by': 'Sắp xếp theo',
      'sort_upcoming': 'Đơn sắp tới',
      'sort_most_applicants': 'Nhiều ứng viên nhất',
      'sort_highest_budget': 'Ngân sách cao nhất',
      'sort_lowest_budget': 'Ngân sách thấp nhất',
      'orders_count': '@count đơn',
      'orders_label': 'Đơn sự kiện',
      'current_yours': 'HIỆN TẠI CỦA BẠN',

      // Event Orders - Content
      'viewing': 'Đang xem',
      'final_price': 'Giá chốt',
      'event_at': 'Tổ chức ngày @day, @date từ lúc @start đến @end',
      'note_label': 'Ghi chú',
      'at_location': 'Ở @address',
      'history_orders_label': 'Lịch sử đơn',
      'history_yours': 'LỊCH SỬ CỦA BẠN',
      'sort_newest': 'Theo ngày đặt',
      'sort_oldest': 'Cũ hơn',
      'sort_latest_activity': 'Mới cập nhật',
      'partner_received': 'Nhận đơn:',
      'unrated': 'Chưa đánh giá',
      'created_at_label': 'Tạo lúc:',

      // Client Order Detail
      'order_details_title': 'Chi tiết đơn hàng',
      'you_are_viewing_history':
          'Bạn đang xem lịch sử, đối tác đã từng được bạn chốt đơn sẽ hiển thị ở đây. Bạn cũng có thể đánh giá trải nghiệm của mình bên dưới',
      'please_wait_a_moment':
          'Vui lòng đợi một lúc, chúng tôi đang gửi thông báo đến cho các đối tác gần đó và sẽ tải lại trang cho bạn',
      'proposed_partner_price': 'Giá đối tác đề xuất',
      'time_warning':
          'Lưu ý: Sau khi đặt đơn, bạn có 24 giờ để chốt nhân sự. Sau 24 giờ nếu không có nhân sự nào được chốt thì đơn hàng sẽ tự động hủy',
      'completion_rate': 'Tỷ lệ hoàn thành',
      'profile': 'Hồ sơ',
      'choose_partner': 'Chọn đối tác',
      'cancel_order': 'Hủy đơn hàng',
      'cancel_book_show': 'Hủy báo giá',
      'confirm_cancel_book_show_title':
          'Bạn có chắc muốn hủy báo giá này không?',
      'confirm_cancel_book_show_desc':
          'Thao tác này sẽ hủy báo giá hiện tại, bạn sẽ không bị tính phí.',
      'cancel_book_show_no_btn': 'Không',
      'cancel_book_show_yes_btn': 'Đồng ý',
      'cancel_book_show_success': 'Đã hủy báo giá thành công!',
      'cancel_book_show_failed': 'Hủy báo giá thất bại, vui lòng thử lại.',
      'applicants_list': 'Danh sách đăng ký',
      'chosen': 'Đã chọn',
      'discounted': 'Đã giảm',
      'rate_now': 'Đánh giá',
      'rate_order': 'Đánh giá đơn hàng',
      'rate_partner': 'Đánh giá đối tác (1-5 sao)',
      'review_service': 'Nhận xét về dịch vụ',
      'share_experience': 'chia sẻ trải nghiệm của bạn...',
      'submit_review': 'Gửi đánh giá',
      'evaluate': 'Đánh giá',
      'arrival_photo_banner': 'Ảnh đã đến nơi',
      'completion_photo_banner': 'Ảnh hoàn thành show',
      'click_to_view_photo': 'Bấm để xem ảnh',
      'booking_photos_title': 'Ảnh đính kèm',
      'booking_photos_subtitle': '@count Ảnh',
      'detailed_rental_info': 'Thông tin thuê chi tiết',
      'detailed_history_info': 'Chi tiết lịch sử đơn',
      'event_date': 'Ngày sự kiện',
      'event_type': 'Loại sụ kiện',
      'special_note': 'Ghi chú đặc biệt',
      'none': 'Không',
      'order_creation_time': 'Thời gian tạo đơn',
      'chosen_partner': 'Đối tác đã chốt',
      'sealing_price': 'Giá niêm phong',
      'apply_voucher_code':
          'Mã giảm giá (Áp dụng vào giá chốt của ứng viên bạn chọn)',
      'apply_code': 'Áp dụng mã',
      'check_and_save_code': 'Kiểm tra & Lưu mã',
      'remove_voucher': 'Xóa mã',
      'voucher_placeholder': 'VD: N1993+1...',
      'applied_code': 'Mã áp dụng',
      'used_voucher': 'Mã giảm giá đã dùng',
      'not_applicable': 'Không áp dụng',
      'voucher_validation_failed': 'Kiểm tra mã thất bại.',
      'remove_voucher_success': 'Đã xóa mã giảm giá.',
      'remove_voucher_failed': 'Xóa mã giảm giá thất bại.',
      'please_enter_voucher_code': 'Vui lòng nhập mã giảm giá.',
      'discount_from_voucher': 'Giá đã giảm từ mã giảm giá: ',
      'review_submitted_success': 'Gửi đánh giá thành công!',
      'please_select_rating': 'Vui lòng chọn số sao đánh giá.',
      'voucher_check_result': 'Kết quả kiểm tra mã',
      'available': 'Khả dụng',
      'valid_voucher': 'Mã giảm giá hợp lệ',
      'discount_amount': 'Mức giảm',
      'on_final_price': 'trên giá chốt',
      'maximum': 'Tối đa',
      'min_order_condition': 'Điều kiện đơn tối thiểu',
      'voucher_apply_hint': 'Mã sẽ áp dụng khi bạn chốt giá với đối tác.',
      'validity_period': 'Thời gian hiệu lực',
      'starts_at': 'Bắt đầu',
      'expires_at_label': 'Hết hạn',
      'usage_count': 'Lượt sử dụng',
      'unlimited_usage': 'Không giới hạn lượt dùng',
      'remaining_usage': 'Còn @count lượt',
      'keep_code_hint': 'Giữ nguyên mã khi bấm "Chọn đối tác".',
      'voucher_saved_temp':
          'Mã đã được lưu tạm thời, chỉ cần giữ nguyên trường mã khi bấm "Chọn đối tác" để áp dụng.',
      'close': 'Đóng',
      'save_code': 'Lưu mã',
      'chat_now': 'Chat ngay',
      'back_to_list': 'Quay lại danh sách',
      'partner_not_found': 'Hiện chưa có đối tác',

      // Confirm Choose Partner Dialog
      'confirm_choose_partner_title': 'Bạn có muốn chọn đối tác (@name)?',
      'confirm_choose_partner_desc':
          'Xác nhận chốt đơn sẽ mở khóa chat với đối tác và không thể chọn lại đối tác khác cho đơn này.',
      'partner_proposed_price_label': 'Đối tác trả giá: ',
      'accept_price_question': 'Bạn có chấp nhận mức giá này không?',
      'confirm_no_btn': 'Không chốt',
      'confirm_yes_btn': 'Chốt đơn!',
      'choose_partner_success': 'Chốt đơn thành công!',
      'choose_partner_failed': 'Chốt đơn thất bại.',
      'partner_selected_notice_title': 'Chúc mừng bạn',
      'partner_selected_notice_subtitle': 'đã tìm được nhân sự',
      'partner_selected_notice_content':
          'Hãy cùng nhân sự xác nhận và trao đổi nội dung ',
      'partner_selected_notice_content_emphasis': 'thật kỹ',
      'partner_selected_notice_wish': 'Chúc bạn có một sự kiện ',
      'partner_selected_notice_wish_emphasis': 'thật vui và trọn vẹn!',

      // Cancel Order Dialog
      'confirm_cancel_order_title': 'Bạn có chắc chắn muốn hủy đơn không?',
      'confirm_cancel_order_desc':
          'Lượt hủy này có thể sẽ tăng tỉ lệ hủy đơn của tài khoản của bạn. Bạn sẽ phải đợi xác nhận nếu đã lỡ chốt đơn với một đối tác bất kỳ. Trong trường hợp đó, hãy chat với đối tác trước khi thực hiện hủy nhé!',
      'cancel_order_no_btn': 'Không hủy',
      'cancel_order_yes_btn': 'Hủy đơn ngay',
      'cancel_success': 'Hủy đơn thành công!',
      'cancel_failed': 'Hủy đơn thất bại, vui lòng thử lại.',

      'network_error': 'Lỗi mạng, vui lòng kiểm tra lại.',
      'fetch_failed': 'Không thể tải dữ liệu.',

      // Asset Orders - Tabs
      'all_orders': 'Tất cả',

      // Asset Orders - Content
      'purchased_designs': 'File - Tài liệu đã mua',
      'category_label': 'Danh mục',
      'load_more_orders': 'Xem thêm đơn hàng',

      // Asset Order Detail
      'report_bill_title': 'Báo cáo sự cố',
      'report_user_title': 'Báo cáo người dùng',
      'report_dialog_description':
          'Vui lòng cung cấp chi tiết về vấn đề bạn đang gặp phải. Chúng tôi sẽ xem xét và xử lý sớm nhất có thể.',
      'report_title_label': 'Tiêu đề',
      'report_title_hint': 'Nhập tiêu đề báo cáo',
      'report_desc_label': 'Mô tả chi tiết',
      'report_desc_hint': 'Trình bày rõ vấn đề bạn gặp phải...',
      'report': 'Báo cáo',
      'report_this_bill': 'Báo cáo đơn hàng này',
      'submit_report': 'Gửi báo cáo',
      'report_success_message': 'Gửi báo cáo sự cố thành công!',
      'report_failed': 'Gửi báo cáo thất bại, vui lòng thử lại.',

      // Asset Order Detail
      'asset_order_detail_title': 'Chi tiết đơn thiết kế',
      'asset_order_details': 'Thông tin đơn hàng',
      'order_id': 'Mã đơn',
      'updated_at_label': 'Cập nhật lúc',
      'payment_method': 'Phương thức thanh toán',
      'design_price': 'Giá thiết kế',
      'tax': 'Thuế',
      'final_total': 'Thành tiền',
      'download_zip': 'Tải ZIP',
      'download': 'Tải xuống',
      'download_starting': 'Đang chuẩn bị tải xuống...',
      'repay': 'Thanh toán lại',

      // Empty States
      'no_current_orders': 'Bạn chưa có đơn hiện tại',
      'no_history_orders': 'Bạn chưa có lịch sử đơn hàng',
      'no_asset_orders': 'Bạn chưa mua thiết kế nào',
      'no_pending_asset_orders': 'Không có đơn chờ xử lý',
      'no_paid_asset_orders': 'Không có đơn đã thanh toán',
      'no_cancelled_asset_orders': 'Không có đơn đã hủy',
      'no_bills': 'Chưa có đơn hàng nào',

      //partner show
      'my_shows': 'Show của tôi',

      'news': 'Mới',
      'booked_shows': 'Đã chốt',
      'upcomings': 'Sắp tới',
      'histories': 'Lịch sử',
      'accept_show': 'Đã đọc, xác nhận show',
      'accept_show_note': 'Xác nhận để chuyển đơn sang mục Sắp tới',
      'accept_show_success': 'Đã xác nhận show, đơn chuyển sang Sắp tới.',
      'accept_show_failed': 'Không thể xác nhận show. Vui lòng thử lại.',
      'no_booked_shows': 'Chưa có show nào chờ bạn xác nhận',

      'detail_info': 'Chi tiết',
      'view_review': 'Xem đánh giá',
      'review_pending_title': 'Chưa có dữ liệu đánh giá',
      'review_pending_desc':
          'Giao diện đã sẵn sàng, phần nội dung đánh giá sẽ được hiển thị sau khi kết nối dữ liệu.',
      'recommend': 'Đề xuất',
      'client_recommends': 'Khách hàng đề xuất dịch vụ này',
      'client_not_recommends': 'Khách hàng chưa đề xuất dịch vụ này',
      'review_created_at': 'Thời gian đánh giá',

      //common
      'login_required': 'Bạn phải đăng nhập trước!',
      'home': 'Trang chủ',
      'bills': 'Đơn',
      'messages': 'Tin nhắn',
      'account': 'Tài khoản',
      'search_with_dot': 'Tìm kiếm...',

      'wallet': 'Ví',
      'income': 'Thu nhập',

      'calendar': 'Lịch',

      'customer': 'Khách hàng',
      'partner': 'Nhân sự',
      'service_provider': 'Nhà cung cấp dịch vụ',

      'refresh': 'Làm mới',

      'last_update': 'Cập nhật lần cuối: @time',
      'time_ago': '@time trước',
      'date': 'Ngày',

      'address': 'Địa chỉ',

      'verified': 'Đã xác minh',
      'unverified': 'Chưa xác minh',
      'verify_account_cta': 'Tài khoản chưa xác minh',
      'verify_account_body': 'Xác minh ngay để tăng độ tin cậy với khách hàng.',
      'verify_now': 'Xác minh ngay',

      'currency': 'VND',
      'trusted_partner': 'Uy tín',
      'orders_posted': 'Đơn đã tạo',
      'quick_stats': 'Thống kê nhanh',
      'last_active': 'Hoạt động lần cuối',
      'services': 'Dịch vụ',
      'customer_reviews': 'Đánh giá từ khách hàng',
      'member_label': 'Thành viên',
      'member_since_year': 'Thành viên • từ @year',
      'loading_profile_preview': 'Đang tải hồ sơ đối tác...',
      'failed_to_load_public_profile': 'Không thể tải hồ sơ đối tác.',
      'introduction': 'Giới thiệu',
      'profile_description_empty': 'Chưa có mô tả.',
      'public_profile_no_services': 'Chưa có dịch vụ nào.',
      'public_profile_no_reviews': 'Chưa có đánh giá nào.',
      'public_profile_no_images': 'Chưa có hình ảnh dịch vụ.',
      'public_profile_no_video': 'Chưa có video giới thiệu.',
      'anonymous_user': 'Người dùng ẩn danh',
      'report_this_user': 'Báo cáo người dùng này',
      'reviews_count_label': 'Đánh giá',

      'upload_id_notification':
          'Sau khi bạn tải lên giấy tờ tùy thân, đội ngũ của chúng tôi sẽ xem xét và xác minh danh tính của bạn trong vòng 24-48 giờ. Bạn sẽ nhận được thông báo khi quá trình xác minh hoàn tất.',
      'identity_verification_pending_title': 'Thông tin CCCD đang chờ duyệt',
      'identity_verification_pending_message':
          'Thông tin CCCD đã gửi sẽ không hiển thị tại đây trong thời gian chờ quản trị viên duyệt. Bạn vẫn có thể nhập và tải lại thông tin CCCD mới nếu cần.',
      'identity_verification_pending_confirm': 'Đã hiểu',

      'click_to_upload': 'Nhấn để tải ảnh lên',
      'click_to_change_image': 'Bấm để thay đổi hình ảnh',
      'upload_description': 'PNG, JPG, JPEG, WEBP (Tối đa 5MB)',
      'profile_upload_description': 'PNG, JPG, JPEG, WEBP (Tối đa 10MB)',
      'show_photo_upload_description': 'PNG, JPG, JPEG, WEBP (Tối đa 20MB)',

      'completed_orders': 'Đơn đã hoàn thành',
      'cancellation_rate': 'Tỷ lệ hủy',

      'front': 'Mặt trước',
      'back': 'Mặt sau',

      'introduction_video': 'Video giới thiệu',
      'video_url': 'URL video',
      'video_url_hint': 'Nhập URL video của bạn',

      'no_data': 'Không có dữ liệu',

      'from': 'Từ',

      'please_wait_before_refreshing': 'Vui lòng đợi trước khi làm mới.',
      'cooldown_active': 'Đang trong thời gian chờ (@seconds giây)',

      'error_occurred': 'Đã xảy ra lỗi, vui lòng thử lại.',

      'sending': 'Đang gửi...',

      'choose_picture': 'Chọn ảnh',
      'change_photo': 'Thay đổi ảnh',
      'remove_photo': 'Bỏ ảnh',

      ///Show
      'take_order': 'Show Chờ Nhận',
      'waiting_show': 'Show Chờ Xử Lý',
      'arrived': 'Đã đến nơi',
      'completed_show': 'Hoàn thành show',
      'waiting': 'Đang chờ',
      'wait_for_process': 'Chờ xử lý',
      'confirmed': 'Đã xác nhận',
      'completed': 'Hoàn thành',
      'expired': 'Hết hạn',
      'in_job': 'Đang thực hiện',
      'cancelled': 'Đã hủy',
      'new_show': 'Show mới',
      'show_quote': 'Báo giá',
      'pending_order': 'Đơn đang chờ',
      'confirmed_order': 'Đơn đã xác nhận',
      'new_applicant': '@count nhân sự mới',
      'new_partner': '@count đối tác mới',
      'waiting_for_response': 'đang chờ phản hồi',
      'loading': 'Đang tải',
      'loading_with_dot': 'Đang tải...',

      'upload_arrived_photo': 'Tải ảnh đã đến nơi',
      'upload_arrived_photo_desc':
          'Tải ảnh lên để xác nhận bạn đã đến địa điểm.',
      'arrival_photo_required': 'Vui lòng tải ảnh đã đến nơi.',

      'upload_completion_photo': 'Tải ảnh hoàn thành show',
      'upload_completion_photo_desc':
          'Tải ảnh lên để xác nhận show đã được hoàn thành.',
      'completion_photo_required': 'Vui lòng tải ảnh hoàn thành show.',
      'show_photo_image_too_large': 'Ảnh vượt quá 20MB, vui lòng chọn ảnh khác',

      'confirm_complete': 'Xác nhận hoàn thành',
      'confirm_complete_message':
          'Bạn có chắc chắn muốn đánh dấu đơn này là đã hoàn thành?',

      'complete_bill_success': 'Đơn đã được hoàn thành!',
      'insufficient_balance': 'Số dư không đủ để hoàn thành đơn!',
      'overdue_bill': 'Đơn đang quá hạn',
      'overdue_bill_workflow_notice':
          'Hãy hoàn thành đơn này để mở khóa quy trình làm việc.',

      'code': 'Mã',
      'status': 'Trạng thái',
      'time': 'Thời gian',
      'location': 'Địa điểm',
      'event': 'Sự kiện',
      'start_time': 'Giờ bắt đầu',
      'end_time': 'Giờ kết thúc',
      'note': 'Ghi chú',
      'no_note': 'Không có ghi chú',
      'price': 'Giá',
      'your_price': 'Giá của bạn',

      'total_price': 'Tổng giá',

      'notification': 'Thông báo',
      'login_successful': 'Đăng nhập thành công! Welcome, @name.',

      'warning': 'Cảnh báo',

      ///New Show
      'accept_new_show': ' Nhận show mới',
      'accept_new_show_desc': 'Xem show mới theo thời gian thực.',

      'apply_for_show': 'Báo giá show',
      'price_quote': 'Báo giá show',
      'price_quote_for_show': 'Báo giá cho show #@code',
      'input_price_quote': 'Nhập giá của bạn',

      'invalid_price': 'Vui lòng nhập giá hợp lệ (tối thiểu @min)',
      'invalid_price_max': 'Vui lòng nhập giá hợp lệ (tối đa @max)',
      'price_quoted': 'Bạn đã báo giá cho show #@code',
      'failed_to_quote_price':
          'Không thể báo giá vì bạn đã bị cấm hoặc số dư không đủ.',
      'quote_error_not_allowed': 'Tài khoản của bạn không được phép báo giá.',
      'quote_error_insufficient_balance':
          'Số dư tài khoản không đủ mức tối thiểu để báo giá show này.',
      'quote_error_order_not_pending':
          'Đơn hàng này không còn ở trạng thái chờ, không thể báo giá.',

      'needs': 'Cần tìm',

      //messages
      'no_messages': 'Chưa có tin nhắn nào',
      'no_messages_desc': 'Hãy thử thuê một nhân sự bất kỳ nhé!',
      'no_further_messages': 'Không còn tin nhắn nào nữa',

      'bill_info': 'Thông tin đơn hàng',

      'conversation': 'Cuộc trò chuyện',
      'type_a_message': 'Nhập tin nhắn...',

      // show_calendar detail
      'bill_code': 'Mã bill',
      'client': 'Khách hàng',
      'category': 'Danh mục',
      'total': 'Thành tiền',
      'no_events_today': 'Không có sự kiện',

      'confirmed_bookings': 'Đơn đã chốt',

      //account
      'general_setting': 'Cài đặt chung',
      'more_setting': 'Cài đặt khác',

      'my_profile': 'Hồ sơ của tôi',
      'introduce': 'Giới thiệu',
      'show_calendar': 'Lịch show',
      'my_reviews': 'Đánh giá của tôi',
      'change_password': 'Đổi mật khẩu',
      'current_password': 'Mật khẩu hiện tại',
      'current_password_hint': 'Nhập mật khẩu hiện tại',
      'new_password': 'Mật khẩu mới',
      'new_password_hint': 'Nhập mật khẩu mới',
      'confirm_new_password': 'Xác nhận mật khẩu mới',
      'confirm_new_password_hint': 'Nhập lại mật khẩu mới',
      'password_change_success': 'Đổi mật khẩu thành công',
      'notification_setting': 'Cài đặt thông báo',
      'message_setting': 'Cài đặt tin nhắn',
      'report_problem': 'Báo cáo vấn đề',
      'privacy_policy': 'Chính sách bảo mật',
      'terms_and_policies': 'Chính sách và Quy định',
      'logout': 'Đăng xuất',

      'add_bank_not_supported':
          'Thêm thẻ ngân hàng hiện chưa được hỗ trợ. Chúng tôi hiện chỉ hỗ trợ PayOS để nạp tiền vào ví!',

      'my_balance_wallet': 'Số dư ví',
      'add_balance': 'Nạp tiền',
      'enter_amount': 'Nhập số tiền',
      'add_source': 'Thêm nguồn',
      'add_new_bank': 'Thêm thẻ ngân hàng mới',
      'save_card': 'Lưu thẻ',
      'cardholder_name': 'Tên chủ thẻ',
      'cardholder_hint': 'Nguyễn Văn A',
      'card_number': 'Số thẻ',
      'card_number_hint': '1234 5678 9012 3456',
      'expire_date': 'Ngày hết hạn',
      'cvv': 'CVV',
      'cvv_hint': '123',

      'transaction_history': 'Lịch sử giao dịch',
      'no_transaction_history': 'Chưa có lịch sử giao dịch',
      'no_balance': 'Chưa có số dư',
      'no_balance_description_1': 'Số dư của bạn hiện là',
      "no_balance_description_2": "vui lòng nạp tiền vào ví.",

      'deposit': 'Nạp tiền',
      'withdraw': 'Rút tiền',

      'transaction_id': 'Mã giao dịch',
      'reason': 'Lý do',
      'balance_change': 'Thay đổi số dư',

      'change_to_partner': 'Chuyển sang đối tác',
      'change_to_client': 'Chuyển sang khách hàng',
      'change_to_desc': 'Chuyển sang giao diện @role?',
      'no_partner_profile': 'Bạn chưa đăng ký thành đối tác',
      'switch_role_too_frequently':
          'Bạn đã chuyển vai trò quá nhiều lần trong thời gian ngắn. Vui lòng thử lại sau.',

      // Payment Result Screen
      'payment_order_code': 'Mã đơn hàng',
      'back_to_home': 'Về trang chủ',
      'payment_success_title': 'Thanh toán thành công!',
      'payment_success_subtitle':
          'Giao dịch của bạn đã được xử lý thành công. Số dư ví sẽ được cập nhật ngay.',
      'payment_pending_title': 'Đang chờ xác nhận',
      'payment_pending_subtitle':
          'Giao dịch đang chờ được xác nhận. Vui lòng kiểm tra lại sau ít phút.',
      'payment_processing_title': 'Đang xử lý...',
      'payment_processing_subtitle':
          'Hệ thống đang xử lý giao dịch của bạn. Vui lòng không đóng ứng dụng.',
      'payment_cancelled_title': 'Giao dịch đã huỷ',
      'payment_cancelled_subtitle':
          'Giao dịch đã bị huỷ hoặc thanh toán không thành công. Vui lòng thử lại.',
      'payment_confirming': 'Đang xác nhận thanh toán...',
      'payment_new_balance': 'Số dư mới:',

      'stage_name': 'Nghệ danh',
      'stage_name_hint': 'Nhập nghệ danh của bạn',

      'basic_info': 'Thông tin cơ bản',
      'partner_info': 'Thông tin đối tác',
      'joined': 'Ngày tham gia',

      'bio': 'Tiểu sử',
      'bio_hint': 'Hãy kể cho chúng tôi về bạn và dịch vụ của bạn...',

      'id_verification': 'Xác thực danh tính',
      'id_card': 'ID Card',
      'id_number': 'Số ID',

      'province': 'Thành phố',
      'district': 'Phường',
      'select_province_first': 'Vui lòng chọn thành phố trước',
      'select_province': 'Chọn thành phố',
      'ward': 'Phường',
      'select_district': 'Chọn phường xã',

      'selfie_image': 'Ảnh selfie',
      'identity_card_image_front': 'Ảnh CCCD mặt trước',
      'identity_card_image_back': 'Ảnh CCCD mặt sau',

      'profile_updated': 'Hồ sơ đã được cập nhật!',

      'logout_title': 'Đăng xuất',
      'logout_message': 'Bạn có chắc chắn muốn đăng xuất?',

      'delete_account': 'Xóa tài khoản',
      'delete_account_title': 'Xóa tài khoản',
      'delete_account_message':
          'Hành động này không thể hoàn tác. Vui lòng nhập mật khẩu để xác nhận.',
      'password_required': 'Vui lòng nhập mật khẩu.',
      'review_comment': 'Nội dung đánh giá',
      'no_review_comment': 'Khách hàng chưa để lại bình luận.',
      'recommendation': 'Đề xuất',
      'rating_details': 'Chi tiết điểm đánh giá',
      'no_partner_reviews': 'Chưa có đánh giá nào',
      'no_partner_reviews_desc':
          'Khi khách hàng hoàn tất đánh giá, các nhận xét sẽ xuất hiện tại đây.',

      ///my services
      'my_services': 'Dịch vụ của tôi',
      'service_areas': 'Khu vực hoạt động',
      'select_service_area': 'Chọn khu vực phục vụ',
      'selected_service_areas': 'Khu vực đã chọn',
      'select_service_area_wards': 'Chọn phường/khu vực phục vụ',
      'service_area_count': 'Đã chọn @count khu vực phục vụ',
      'service_areas_saved': 'Đã lưu khu vực phục vụ thành công!',
      'no_service_areas': 'Bạn chưa chọn khu vực phục vụ nào',
      'load_more_service_areas': 'Xem thêm khu vực',
      'search_service_area_to_remove': 'Tìm khu vực cần xóa',
      'no_matching_service_areas': 'Không tìm thấy khu vực phù hợp',
      'clear_all': 'Xóa tất cả',
      'select_all_city_wards': 'Chọn tất cả',
      'unselect_city_wards': 'Bỏ chọn thành phố này',
      'ward_count': '@count phường',
      'unknown_province': 'Chưa rõ thành phố',
      'add_service': 'Thêm dịch vụ',
      'add_service_subtitle':
          'Thêm dịch vụ của bạn. Giới thiệu dịch vụ chỉ hỗ trợ cho admin duyệt không hiển thị cho khách hàng',
      'edit_service_subtitle':
          'Danh mục của dịch vụ, hiện không trợ thay đổi giới thiệu',
      'no_services': 'Bạn chưa có dịch vụ nào',
      'manage_media': 'Quản lý ảnh',
      'service_media_info': 'Giới thiệu dịch vụ cho admin',
      'select_category': 'Chọn danh mục',
      'service_created': 'Dịch vụ đã được tạo thành công!',
      'images_count': 'Số lượng ảnh',
      'service_images': 'Ảnh giới thiệu dịch vụ cho khách',
      'no_media_yet': 'Chưa có media nào',
      'tap_add_media_hint':
          'Nhấn vào nút "Thêm media" để admin có thể duyệt dịch vụ của bạn nhanh hơn.',
      'tap_add_images_hint':
          'Nhấn vào nút "Thêm ảnh" để khách hàng có thể xem dịch vụ của bạn.',
      'media_required': 'Vui lòng thêm ít nhất 1 media.',
      'media_item': 'Media',
      'media_url': 'Đường dẫn video',
      'media_name': 'Tên video',
      'media_description': 'Mô tả',
      'media_name_hint': 'VD: Giới thiệu dịch vụ',
      'media_description_hint': 'Mô tả ngắn về video...',
      'manage_service_images': 'Ảnh dịch vụ',
      'no_images_yet': 'Chưa có ảnh nào',
      'add_images': 'Thêm ảnh',
      'uploading_images': 'Đang tải ảnh lên...',
      'images_limit_reached': 'Đã đạt giới hạn 10 ảnh',
      'image_format_not_supported':
          'Định dạng ảnh không được hỗ trợ, vui lòng chọn PNG, JPG, JPEG hoặc WEBP',
      'image_too_large': 'Ảnh vượt quá 5MB, vui lòng chọn ảnh khác',
      'avatar_image_too_large':
          'Ảnh đại diện vượt quá 10MB, vui lòng chọn ảnh khác',
      'profile_image_too_large': 'Ảnh vượt quá 10MB, vui lòng chọn ảnh khác',
      'delete_image_confirm_title': 'Xóa ảnh?',
      'delete_image_confirm_desc':
          'Ảnh sẽ bị xóa vĩnh viễn và không thể khôi phục.',

      ///Statistics
      'revenue_statistics': 'Thống kê doanh thu',
      'monthly_revenue': 'Doanh thu hàng tháng',
      'last_12_months': '12 tháng qua',
      'overview': 'Tổng quan',
      'number_of_customers': 'Số lượng khách hàng',
      'satisfaction_rate': 'Tỷ lệ hài lòng',
      'revenue': 'Doanh thu',
      'orders_processed': 'Đơn hàng đã nhận',
      'top_services': 'Dịch vụ phổ biến',
      'orders_placed': 'Đơn hàng đã đặt',

      ///Statuses
      'success': 'Thành công',
      'failed': 'Thất bại',
      'error': 'Lỗi',
      'info': 'Thông tin',

      'approved': 'Đã duyệt',
      'rejected': 'Đã từ chối',
      'pending': 'Đang chờ',

      'pending_status': 'Chờ xử lý',
      'paid_status': 'Đã thanh toán',
      'cancelled_status': 'Đã hủy',

      'forbidden': 'Không có quyền',
      'not_found': 'Không tìm thấy',
      'invalid_request': 'Yêu cầu không hợp lệ',
      'load_data_failed': 'Không thể tải dữ liệu',
      'update_failed': 'Cập nhật thất bại',

      ///times
      'just_now': 'vừa xong',
      'minute_ago': '@count phút trước',
      'minutes_ago': '@count phút trước',
      'hour_ago': '@count giờ trước',
      'hours_ago': '@count giờ trước',
      'day_ago': '@count ngày trước',
      'days_ago': '@count ngày trước',
      'month_ago': '@count tháng trước',
      'months_ago': '@count tháng trước',
      'year_ago': '@count năm trước',
      'years_ago': '@count năm trước',

      ///buttons
      'next': 'Tiếp theo',
      'register': 'Đăng ký',
      'login': 'Đăng nhập',
      'start_now': 'Bắt đầu ngay',
      'start': 'Bắt đầu',
      'previous': 'Trước',
      'skip': 'Bỏ qua',
      'cancel': 'Hủy',
      'done': 'Xong',
      'confirm': 'Xác nhận',
      'take_photo': 'Chụp ảnh',
      'complete': 'Hoàn thành',
      'edit_profile': 'Chỉnh sửa hồ sơ',
      'save': 'Lưu',
      'edit': 'Chỉnh sửa',
      'delete': 'Xóa',
      'enter': 'Nhập',
      'add': 'Thêm',
      'add_media': 'Thêm media',
      'update': 'Cập nhật',
      'tap_to_change_avatar': 'Nhấn để thay đổi ảnh đại diện',

      // partner show filter
      'filter_orders': 'Lọc đơn hàng',
      'search_orders_hint': 'Tìm theo mã đơn, khách hàng, địa điểm...',
      'date_filter_label': 'Lọc theo ngày sự kiện',
      'date_all': 'Tất cả',
      'date_today': 'Hôm nay',
      'date_this_week': 'Tuần này',
      'date_this_month': 'Tháng này',
      'updated_filter_label': 'Thao tác gần đây',
      'updated_all': 'Tất cả',
      'updated_today': 'Hôm nay',
      'updated_last_24_hours': '24 giờ qua',
      'updated_last_3_days': '3 ngày qua',
      'updated_last_7_days': '7 ngày qua',
      'updated_last_30_days': '30 ngày qua',
      'sort_recent_activity': 'Thao tác gần nhất',
      'sort_label': 'Sắp xếp theo',
      'sort_date_asc': 'Ngày tăng dần',
      'sort_date_desc': 'Ngày giảm dần',
      'sort_price_asc': 'Giá tăng dần',
      'sort_price_desc': 'Giá giảm dần',
      'apply_filter': 'Áp dụng',
      'clear_filter': 'Xóa lọc',
      'no_filter_results': 'Không có đơn nào khớp với bộ lọc',

      //dev
      'in_dev': 'Tính năng đang phát triển',

      'camera_access_required': 'Yêu cầu quyền truy cập Camera',
      'camera_permission_denied_desc':
          'Bạn đã từ chối quyền truy cập máy ảnh trước đó. Để chụp ảnh, vui lòng vào Cài đặt và cấp quyền cho ứng dụng.',
      'microphone_access_required': 'Yêu cầu quyền truy cập Micro',
      'microphone_permission_denied_desc':
          'Bạn đã từ chối quyền truy cập micro trước đó. Để thực hiện và nhận cuộc gọi, vui lòng vào Cài đặt và cấp quyền cho ứng dụng.',
      'open_settings': 'Mở Cài đặt',
    },
    'en_US': {
      'chat_send_file': 'Send file',
      'chat_send_video': 'Send video',
      'chat_video_gallery': 'Choose from video library',
      'chat_choose_from_files': 'Choose from Files',
      'chat_choose_all_files': 'All files (Adobe and other formats)',
      'chat_remove_attachment_first':
          'Remove the selected attachment or images first.',
      'chat_attachment_format_error': 'Unsupported file format.',
      'chat_file_size_error': 'Files must not exceed 20 MB.',
      'chat_video_size_error': 'Videos must not exceed 50 MB.',
      'chat_attachment_empty': 'The file is empty or unreadable.',
      'chat_caption_too_long': 'Captions must not exceed 20,000 characters.',
      'chat_attachment_unavailable': 'This attachment is no longer available.',
      'chat_pick_failed': 'Could not select the file. Please try again.',
      'chat_upload_failed': 'Could not send the attachment. You can retry.',
      'chat_upload_too_large':
          'The server rejected the upload size. Please try a smaller file.',
      'chat_access_denied': 'You no longer have access to this chat.',
      'chat_no_file_app': 'No app is installed that can open this file.',
      'chat_open_failed': 'Could not open this file.',
      'chat_download_failed': 'Could not download the file. Please try again.',
      'chat_downloading': 'Downloading…',
      'chat_watch_video': 'Watch video',
      'chat_open_file': 'Download and open file',
      'chat_uploading': 'Sending',
      'chat_retry': 'Retry',
      'chat_discard': 'Discard',
      'chat_video_playback_failed':
          'Could not play this video. The format may be unsupported or the attachment unavailable.',
      'chat_pause': 'Pause',
      'chat_play': 'Play',
      'chat_open_external': 'Download and open in another app',
      'cancel_book_show_not_allowed':
          'This booking is no longer pending and cannot be cancelled.',
      //choose your side screen
      'title_choose_your_side': 'Are you a customer or \na service provider?',

      // introduction screen
      'client_step_1_intro': 'Tough Event? We’ve Got You Covered!',
      'client_step_2_intro': 'Any Task, Any Place, Anytime',
      'client_step_3_intro': 'Big or Small? Find Partners Instantly!',

      'partner_step_1_intro': 'Get jobs instantly, connect fast',
      'partner_step_2_intro': 'Flexible. Work From Anywhere',
      'partner_step_3_intro': 'Hands-on Support, Level Up Your Skills',

      //login screen
      'welcome_back': 'Welcome Back!',
      'login_subtitle': 'Sign in to continue your journey.',
      'or': 'Or',

      'username': 'Username',
      'username_hint': 'Gmail or phone number',

      'password': 'Password',
      'password_hint': '********',
      'password_invalid': 'Password must be at least 8 characters long.',

      'logging_loading': 'Logging in...',
      'terms_of_use': 'Terms of Use',
      'terms_acceptance_text': 'I agree to the ',
      'terms_acceptance_required':
          'Please agree to the Terms of Use and Privacy Policy to continue.',
      'terms_zero_tolerance_notice':
          'I understand there is zero tolerance for objectionable content and abusive behavior.',
      'terms_prompt_title': 'Accept the terms?',
      'terms_prompt_message':
          'You need to accept the Terms of Use and Privacy Policy to continue. By clicking OK you agree to our Terms of Use and Privacy Policy.',
      'terms_prompt_accept': 'OK',

      //forgot password screen
      'forgot_password': 'Forgot Password',
      'forgot_password_subtitle':
          'Enter your registered email or phone number. We will check and provide a verification method.',
      'fp_method_phone': 'Via Phone',
      'fp_method_phone_subtitle':
          'Send an OTP to your phone number to reset your password.',
      'fp_method_email': 'Via Email',
      'fp_method_email_subtitle':
          'Send a password reset link to your email address.',
      'fp_enter_phone_title': 'Enter your phone number',
      'fp_enter_phone_subtitle':
          'We will send an OTP to your phone number to reset your password.',
      'fp_enter_email_title': 'Enter your email address',
      'fp_enter_email_subtitle':
          'We will send a password reset link to your email address.',
      'fp_send_otp': 'Send OTP',
      'fp_send_reset_email': 'Send password reset link',
      'fp_otp_title': 'Enter OTP',
      'fp_otp_subtitle':
          'We have sent an OTP to your Zalo number. Please enter the code to reset your password.',
      'fp_email_sent_title': 'Email Sent',
      'fp_email_sent_subtitle':
          'We have sent a password reset link to your email address.',
      'fp_email_sent_card_title': 'Email Sent',
      'fp_email_spam_hint':
          'Please check your spam folder if you do not see the email in your inbox.',
      'fp_back_to_login': 'Back to Login',
      'fp_resend_email': 'Resend Email',
      'fp_new_password_title': 'Set New Password',
      'fp_new_password_subtitle': 'Enter a new password for your account.',
      'fp_confirm_new_password': 'Confirm New Password',

      'fp_user_not_found': 'No account found with that email or phone number.',
      'fp_invalid_token': 'Invalid or expired token. Please try again.',
      'passwords_do_not_match': 'Passwords do not match.',
      'fp_reset_password_success':
          'Your password has been reset successfully! Please log in with your new password.',

      'resetting_password': 'Resetting password...',

      //register screen
      'create_account': 'Create Account',
      'register_subtitle':
          'Fill in your details to start your journey with us.',
      'full_name': 'Full Name',
      'name_hint': 'Enter your full name',
      'name_required': 'Please enter your full name.',
      'email_address': 'Email Address',
      'email_hint': 'email@example.com',
      'email_required': 'Please enter your email address.',
      'phone_number': 'Phone Number',
      'phone_hint': '0987654321',
      'identity_card_number': 'Identity Card Number',
      'cccd_hint': 'Enter your ID card number',
      'password_confirmation': 'Confirm Password',
      'password_confirmation_hint': 'Re-enter password',
      'password_mismatch_error': 'Passwords do not match.',
      'password_rule_min_length': 'Password must be at least 12 characters.',
      'password_rule_letters': 'Password must contain at least one letter.',
      'password_rule_mixed_case':
          'Password must contain both upper and lowercase letters.',
      'password_rule_numbers': 'Password must contain at least one number.',
      'password_rule_symbols':
          'Password must contain at least one special character.',
      'PASSWORD_COMPROMISED':
          'This password has appeared in a data breach. Please choose a different one.',
      'MIN_LENGTH_NOT_MET': 'Password must be at least 12 characters.',
      'MISSING_LETTERS': 'Password must contain at least one letter.',
      'MISSING_MIXED_CASE':
          'Password must contain both upper and lowercase letters.',
      'MISSING_NUMBERS': 'Password must contain at least one number.',
      'MISSING_SYMBOLS':
          'Password must contain at least one special character.',
      'PASSWORD_CONFIRMATION_MISMATCH': 'Password confirmation does not match.',
      'search': 'Search...',
      'province_city': 'Province / City',
      'select_province_hint': 'Select your operating area...',
      'ward_district': 'Ward / District',
      'select_ward_hint': 'Select ward, district...',
      'creating_account_loading': 'Creating account...',
      'create_account_btn': 'Create Account',
      'name_invalid': 'Please enter your full name.',
      'email_invalid': 'Please enter a valid email.',
      'phone_invalid': 'Please enter a valid phone number.',
      'cccd_invalid': 'Please enter a valid ID card number.',
      'register_successful': 'Registration successful!',
      'please_select_location': 'Please select your operating area.',
      'failed_to_load_provinces': 'Failed to load provinces.',
      'failed_to_load_wards': 'Failed to load wards.',
      'notifications': 'Notifications',
      'no_notifications': 'No notifications',
      'conversations': 'Conversations',
      'orders': 'Orders',

      //verify screen
      'verify_account': 'Verify Your Account',
      'verify_account_subtitle': 'Choose verification method  ',
      'verify_via_email': 'Verify via Email',
      'verify_via_zalo': 'Verify via Zalo',
      'verify_zalo_subtitle': 'Send OTP to @phone',
      'verify_email_title': 'Verify Your Email',
      'verify_phone_title': 'Verify Your Phone',
      'verify_email_otp_subtitle':
          'We have sent an OTP to your email address. Please enter the code to verify.',
      'verify_phone_otp_subtitle':
          'We have sent an OTP via Zalo message to your phone number. Please enter the code to verify.',
      'enter_otp': 'Enter OTP',
      'continue_btn': 'Continue',
      'verify_btn': 'Verify',
      'verifying': 'Verifying...',
      'resend_otp': 'Resend OTP',
      'back_to_method': 'Back to method',
      'otp_invalid': 'Please enter a valid 6-digit OTP.',
      'verify_success': 'Verification successful!',
      'otp_sent': 'OTP has been sent.',
      'otp_resent': 'OTP has been resent.',
      'account_unverified':
          'Your account is not verified. Please verify to continue.',
      'otp_cooldown':
          'Please wait before requesting another OTP. (@seconds seconds remaining)',
      'otp_max_attempts':
          'You have reached the maximum number of OTP attempts. Please try again after @hours hours.',
      'resend_otp_cooldown': 'You can request a new OTP in @seconds seconds.',
      'email_sent':
          'Verification email has been sent. Please check your spam folder if you do not see the email in your inbox.',
      'check_verification_button': 'Check Verification Status',
      'email_not_verified':
          'Your email is not verified yet. Please check your inbox and click the verification link.',

      //search hints
      'search_hint_1': 'What service are you looking for?',
      'search_hint_2': 'What do you need for your event?',
      'search_hint_3': 'Are you planning an event?',

      //guest
      'dont_have_account': "Don't have a Sự kiện tốt account?",
      'partner_register_now': 'Register to start working today!',
      'customer_register_now': 'Register to experience the service today!',
      'register_now': 'Register Now',
      'become_partner': 'Become a Partner',
      'no_blogs': 'No blogs available',
      'guest_intro_title': 'Book a show with a single tap',
      'guest_intro_description':
          'See how we connect clowns, MCs, magicians, workshop hosts, and mascots for any event in 30 seconds.',

      //partner home
      'quick_actions': 'Quick Actions',
      'view_details': 'View Details',
      'order_status': 'Order status',
      'waiting_client_confirm': 'Awaiting client',
      'support_center': 'Support',
      'support_banner_subtitle': 'Message, call and connect with us',
      'support_chat': 'Message',
      'support_call': 'Call',
      'social_networks': 'Social media',
      'social_community': 'Sự Kiện Tốt community',
      'cannot_open_link': 'Unable to open the link',
      'new_rate': '@rates New Reviews',
      'from_clients': 'from customers',

      // client home
      'rent_product': 'Event Rentals',
      'file_product': 'Digital Design Files',
      'blog': 'Blog',
      'news_and_blogs': 'Event locations',
      'see_more': 'See More',
      'partner_search': 'Partner Search',
      'popular_services': 'Popular services',
      'view_all': 'View all',

      // client partner detail
      'contact': 'Contact',
      'support': 'Support',
      'contact_via': 'Choose contact method',
      'call_hotline': 'Call hotline',
      'open_zalo': 'Chat on Zalo',
      'no_contact_info': 'No contact info available',
      'rent': 'Rent',
      'book_now': 'Book now',
      'main_info': 'Main info',
      'type': 'Type',
      'field': 'Field',
      'partner_type': 'Partner type',
      'rate': 'Rate',
      'rate_count': '@rate ratings',
      'detailed_info': 'Detailed',
      'and': 'and',
      'about_the': 'about the',
      'service': 'service',
      'reference_price': 'Reference price',
      'contact_to_get_detail_and_best_deal':
          'Contact to get detail and best deal',
      'partner_trustworthy': 'A trusted partner, fully verified.',
      'partner_professional': 'Professional and dedicated service.',
      'partner_competitive': 'Competitive and transparent pricing.',

      // client booking
      'booking_title': 'Book a Show',
      'booking_subtitle': 'Fill in the details to book your event.',
      'booking_start_time': 'Start time',
      'booking_end_time': 'End time',
      'booking_time_placeholder': 'hh:mm',
      'booking_event_date': 'Event date',
      'booking_date_placeholder': 'dd/mm/yyyy',
      'booking_event_type': 'Event type',
      'booking_event_type_placeholder': 'Select event type',
      'booking_event_custom': 'Event details (Optional)',
      'booking_event_custom_placeholder':
          "e.g., Visit the President's Mausoleum",
      'booking_note_optional': 'Additional notes (Optional)',
      'booking_note_placeholder': 'e.g., Need staff with yellow uniforms',
      'booking_location': 'Location',
      'booking_location_ward': 'Ward',
      'booking_select_province': 'Select province/city',
      'booking_select_ward': 'Select ward',
      'booking_address_detail': 'Detailed address',
      'booking_address_placeholder': 'Street, building...',
      'booking_back': 'Back',
      'booking_submit': 'Find staff',
      'booking_submit_notice_title_prefix': 'INFORMATION ',
      'booking_submit_notice_title_primary': 'YOU SHOULD KNOW',
      'booking_submit_notice_platform_title': 'EVENT STAFF CONNECTION PLATFORM',
      'booking_submit_notice_platform_content':
          'Good Event is a technology platform connecting customers with independent event staff and does not directly provide services.',
      'booking_submit_notice_confirm_title': 'CONFIRM SERVICE & STAFF DETAILS',
      'booking_submit_notice_confirm_content':
          'To protect your rights, please carefully confirm the work scope, service price, staff photos/videos, time, location, and requirements before and after the service.',
      'booking_submit_notice_agreement_title': 'AGREE DIRECTLY IN THE APP',
      'booking_submit_notice_agreement_content':
          'All agreements about work scope, time, and cost are exchanged directly between you and the staff.',
      'booking_submit_notice_support_title': 'SUPPORT WHEN ISSUES OCCUR',
      'booking_submit_notice_support_content':
          'Good Event only applies support policies to work scope and service prices recorded in the app.',
      'booking_submit_notice_note':
          'Note: By continuing to find staff, you confirm that you have read and agreed to the information above.',
      'booking_submit_notice_closing':
          'Thank you for trusting and choosing Good Event. We wish you a successful and complete program!',
      'booking_submit_notice_confirm_button': 'AGREE & FIND STAFF',
      'booking_submitted_notice_title':
          'Good Event has sent your request to suitable staff',
      'booking_submitted_notice_content':
          'Staff in your area will check the schedule, location, and program details to send the most suitable quote.',
      'booking_submitted_notice_subtitle':
          'Please wait a few minutes for a response.',
      'booking_submitted_notice_button': 'Got it',
      'booking_success': 'Booking successful!',
      'booking_status_unknown':
          'We could not confirm whether your order was created. Please check your orders before booking again.',
      'please_wait': 'Please wait...',
      'event_type_custom': 'Others',
      'event_type_wedding': 'Wedding',
      'event_type_conference': 'Conference',
      'event_type_birthday': 'Birthday',
      'booking_stage_time_title': 'Select time',
      'booking_stage_time_subtitle': 'Pick start/end time and event date.',
      'booking_stage_event_title': 'Event details',
      'booking_stage_event_subtitle':
          'Describe the event and add notes if needed.',
      'booking_stage_accessories_title': 'Choose accessories',
      'booking_stage_accessories_subtitle':
          'Choose accessories needed for your event (optional).',
      'booking_accessories_fee_notice':
          'Additional fees may apply for selected accessories.',
      'booking_accessories_empty':
          'There are no accessories available for this category.',
      'accessories': 'Accessories',
      'booking_requires_invoice': 'Invoice?',
      'booking_requires_invoice_subtitle':
          'Select this if you need an invoice for this order.',
      'requires_invoice': 'Invoice requested',
      'invoice_required': 'Invoice requested',
      'invoice_not_required': 'No invoice requested',
      'yes': 'Yes',
      'no': 'No',
      'booking_stage_location_title': 'Select location',
      'booking_stage_location_subtitle':
          'Choose area and enter detailed address.',
      'booking_stage_photo_title': 'Add reference photos (Optional)',
      'booking_stage_photo_subtitle':
          'Optional: Add up to 5 reference photos to help the partner understand your requirements better.',
      'booking_stage_photo_subtitle_2':
          'You can skip this step. Supports JPEG, PNG, JPG, WEBP, and up to 20MB per photo.',
      'booking_stage_photo_cannot_select':
          'Cannot select photo. Please try again.',
      'booking_stage_photo_empty': 'No photo added',
      'booking_stage_photo_empty_subtitle':
          'You can add up to 5 reference photos to help the partner understand your requirements better.',
      'booking_stage_photo_selected_count': '@count/@max photos selected',
      'booking_stage_photo_full': 'Photo limit reached',
      'booking_stage_photo_max_error':
          'You can add up to 5 requirement photos only.',
      'booking_stage_photo_max_notice':
          'Only up to 5 requirement photos are accepted.',
      'start_over': 'Start over',

      // client order
      'my_orders': 'My Orders',
      'event_orders': 'Event Orders',
      'asset_orders': 'Asset Orders',

      // Event Orders - Tabs
      'current_orders': 'Current Orders',
      'history': 'History',
      'applicants_list': 'Applicants List',
      'chosen': 'Chosen',
      'discounted': 'Discounted',
      'rate_now': 'Rate now',
      'rate_order': 'Rate Order',
      'rate_partner': 'Rate Partner (1-5 stars)',
      'review_service': 'Service Review',
      'share_experience': 'share your experience...',
      'submit_review': 'Submit Review',

      // Event Orders - Status
      'status_pending': 'Pending',
      'status_confirmed': 'Confirmed',
      'status_in_job': 'At Location',
      'status_completed': 'Completed',
      'status_cancelled': 'Cancelled',

      // Event Orders - Filters
      'search_orders': 'Search orders...',
      'sort_by': 'Sort by',
      'sort_upcoming': 'Upcoming Orders',
      'sort_most_applicants': 'Most Applicants',
      'sort_highest_budget': 'Highest Budget',
      'sort_lowest_budget': 'Lowest Budget',
      'orders_count': '@count orders',
      'orders_label': 'Orders',
      'current_yours': 'CURRENT OF YOURS',

      // Event Orders - Content
      'viewing': 'Viewing',
      'final_price': 'Final Price',
      'event_at': 'Event on @day, @date from @start to @end',
      'note_label': 'Note',
      'at_location': 'At @address',
      'history_orders_label': 'History Orders',
      'history_yours': 'HISTORY OF YOURS',
      'sort_newest': 'By order date',
      'sort_oldest': 'Oldest',
      'sort_latest_activity': 'Latest activities',
      'partner_received': 'Partner:',
      'unrated': 'Not rated',
      'created_at_label': 'Created at:',

      // Client Order Detail
      'order_details_title': 'Order Details',
      'you_are_viewing_history':
          'You are viewing history. The partner you finalized will be shown here. You can also evaluate your experience below.',
      'please_wait_a_moment':
          'Please wait a moment, we are sending notifications to nearby partners and will reload the page for you.',
      'proposed_partner_price': 'Partner Proposed Price',
      'time_warning':
          'Note: After placing your order, you have 24 hours to finalize your staffing. After 24 hours, if no staff is finalized, the order will be automatically canceled.',
      'completion_rate': 'Completion Rate',
      'profile': 'Profile',
      'choose_partner': 'Choose Partner',
      'evaluate': 'Evaluate',
      'arrival_photo_banner': 'Arrival Photo',
      'completion_photo_banner': 'Completion Photo',
      'click_to_view_photo': 'Tap to view photo',
      'booking_photos_title': 'Attached Photos',
      'booking_photos_subtitle': '@count photos',
      'detailed_rental_info': 'Detailed Rental Info',
      'detailed_history_info': 'Detailed History Info',
      'event_date': 'Event Date',
      'event_type': 'Event Type',
      'special_note': 'Special Note',
      'none': 'None',
      'order_creation_time': 'Order Creation Time',
      'chosen_partner': 'Chosen Partner',
      'sealing_price': 'Sealing Price',
      'apply_voucher_code':
          'Voucher Code (Applied to the final price of the chosen applicant)',
      'apply_code': 'Apply Code',
      'check_and_save_code': 'Check & Save Code',
      'remove_voucher': 'Remove code',
      'voucher_placeholder': 'EX: N1993+1...',
      'applied_code': 'Applied Code',
      'used_voucher': 'Used voucher',
      'not_applicable': 'Not Applicable',
      'voucher_validation_failed': 'Voucher validation failed.',
      'remove_voucher_success': 'Voucher removed.',
      'remove_voucher_failed': 'Failed to remove voucher.',
      'please_enter_voucher_code': 'Please enter a voucher code.',
      'discount_from_voucher': 'Price discounted from voucher: ',
      'review_submitted_success': 'Review submitted successfully!',
      'please_select_rating': 'Please select a rating.',
      'voucher_check_result': 'Voucher check result',
      'available': 'Available',
      'valid_voucher': 'Valid voucher',
      'discount_amount': 'Discount amount',
      'on_final_price': 'on final price',
      'maximum': 'Maximum',
      'min_order_condition': 'Minimum order condition',
      'voucher_apply_hint':
          'Voucher will apply when you finalize with a partner.',
      'validity_period': 'Validity period',
      'starts_at': 'Starts at',
      'expires_at_label': 'Expires at',
      'usage_count': 'Usage count',
      'unlimited_usage': 'Unlimited usage',
      'remaining_usage': '@count uses remaining',
      'keep_code_hint': 'Keep the code when tapping "Choose Partner".',
      'voucher_saved_temp':
          'Voucher saved temporarily. Keep the field as is when finalizing to apply.',
      'close': 'Close',
      'save_code': 'Save Code',
      'chat_now': 'Chat Now',
      'cancel_order': 'Cancel Order',
      // Hủy báo giá
      'cancel_book_show': 'Cancel this booking',
      'confirm_cancel_book_show_title': 'Cancel this booking?',
      'confirm_cancel_book_show_desc':
          'This will revert accepting the current order, you will not be charged.',
      'cancel_book_show_no_btn': 'No',
      'cancel_book_show_yes_btn': 'Confirm',
      'cancel_book_show_success': 'Booking cancelled successfully!',
      'cancel_book_show_failed': 'Failed to cancel booking, please try again.',
      'back_to_list': 'Back to List',
      'partner_not_found': 'Currently no partners found',

      // Confirm Choose Partner Dialog
      'confirm_choose_partner_title': 'Do you want to choose partner (@name)?',
      'confirm_choose_partner_desc':
          'Finalizing the order will unlock chat with the partner and you won\'t be able to choose another partner for this order.',
      'partner_proposed_price_label': 'Partner proposed price: ',
      'accept_price_question': 'Do you accept this price?',
      'confirm_no_btn': 'No, not yet',
      'confirm_yes_btn': 'Finalize now!',
      'choose_partner_success': 'Partner chosen successfully!',
      'choose_partner_failed': 'Failed to choose partner.',
      'partner_selected_notice_title': 'Congratulations',
      'partner_selected_notice_subtitle': 'you found the right staff',
      'partner_selected_notice_content':
          'Please confirm and discuss every detail with your staff ',
      'partner_selected_notice_content_emphasis': 'carefully',
      'partner_selected_notice_wish': 'Wishing you an event that is ',
      'partner_selected_notice_wish_emphasis': 'joyful and memorable!',

      // Cancel Order Dialog
      'confirm_cancel_order_title':
          'Are you sure you want to cancel the order?',
      'confirm_cancel_order_desc':
          'This cancellation may increase your account\'s cancellation rate. You will need confirmation if you have already finalized with a partner. In that case, please chat with the partner before cancelling!',
      'cancel_order_no_btn': 'No, my mistake',
      'cancel_order_yes_btn': 'Cancel now',
      'cancel_success': 'Order cancelled successfully!',
      'cancel_failed': 'Failed to cancel order, please try again.',

      'network_error': 'Network error, please check again.',
      'fetch_failed': 'Failed to load data.',

      // Asset Orders - Tabs
      'all_orders': 'All',

      // Asset Orders - Content
      'purchased_designs': 'Purchased Designs',
      'category_label': 'Category',
      'load_more_orders': 'Load More Orders',

      // Empty States
      'no_current_orders': 'No current orders',
      'no_history_orders': 'No order history',
      'no_asset_orders': 'No purchased designs yet',
      'no_pending_asset_orders': 'No pending orders',
      'no_paid_asset_orders': 'No paid orders',
      'no_cancelled_asset_orders': 'No cancelled orders',

      //partner show
      'my_shows': 'My Shows',

      'news': 'News',
      'booked_shows': 'Booked',
      'upcomings': 'Upcomings',
      'histories': 'Histories',
      'accept_show': 'Read, confirm show',
      'accept_show_note': 'Confirm to move this order to Upcoming',
      'accept_show_success': 'Show confirmed and moved to Upcomings.',
      'accept_show_failed': 'Unable to confirm the show. Please try again.',
      'no_booked_shows': 'No shows are waiting for your confirmation',

      'detail_info': 'Detail',
      'view_review': 'View review',
      'review_pending_title': 'No review data yet',
      'review_pending_desc':
          'The interface is ready. Review content will appear here after data is connected.',
      'recommend': 'Recommend',
      'client_recommends': 'The client recommends this service',
      'client_not_recommends': 'The client does not recommend this service yet',
      'review_created_at': 'Review time',

      //common
      'login_required': 'You must login first!',
      'home': 'Home',
      'bills': 'Bills',
      'messages': 'Messages',
      'account': 'Account',
      'search_with_dot': 'Search...',

      'wallet': 'Wallet',
      'income': 'Income',

      'calendar': 'Calendar',
      'customer': 'Customer',
      'partner': 'Partner',
      'service_provider': 'Service Provider',

      'refresh': 'Refresh',

      'last_update': 'Last update: @time',
      'time_ago': '@time ago',
      'date': 'Date',

      'address': 'Address',

      'verified': 'Verified',
      'unverified': 'Unverified',
      'trusted_partner': 'Trusted',
      'verify_account_cta': 'Account not verified',
      'verify_account_body': 'Verify now to build trust with clients.',
      'verify_now': 'Verify Now',

      'currency': 'VNĐ',

      'click_to_upload': 'Click to upload',
      'click_to_change_image': 'Click to change image',
      'upload_description': 'PNG, JPG, JPEG, WEBP (Maximum 5MB)',
      'profile_upload_description': 'PNG, JPG, JPEG, WEBP (Maximum 10MB)',
      'show_photo_upload_description': 'PNG, JPG, JPEG, WEBP (Maximum 20MB)',

      'completed_orders': 'Completed Orders',
      'cancellation_rate': 'Cancelled rate',
      'orders_posted': 'Orders Posted',
      'quick_stats': 'Quick Stats',
      'last_active': 'Last Active',
      'services': 'Services',
      'customer_reviews': 'Customer Reviews',
      'member_label': 'Member',
      'member_since_year': 'Member • since @year',
      'loading_profile_preview': 'Loading partner profile...',
      'failed_to_load_public_profile': 'Failed to load partner profile.',
      'introduction': 'Introduction',
      'profile_description_empty': 'No description yet.',
      'public_profile_no_services': 'No services yet.',
      'public_profile_no_reviews': 'No reviews yet.',
      'public_profile_no_images': 'No service images yet.',
      'public_profile_no_video': 'No introduction video yet.',
      'anonymous_user': 'Anonymous user',
      'report_this_user': 'Report this user',
      'reviews_count_label': 'Reviews',

      'upload_id_notification':
          'After uploading your ID, our team will review and verify your identity within 24-48 hours. You will receive a notification once the verification is complete.',
      'identity_verification_pending_title': 'ID verification pending',
      'identity_verification_pending_message':
          'Your submitted ID information is hidden here while it is being reviewed by an administrator. You can still enter and upload updated ID information if needed.',
      'identity_verification_pending_confirm': 'Got it',

      'front': 'Front',
      'back': 'Back',

      'introduction_video': 'Introduction video',
      'video_url': 'Video URL',
      'video_url_hint': 'e.g., YouTube or Vimeo link',

      'no_data': 'No data',

      'from': 'From',

      'please_wait_before_refreshing':
          'Please wait a moment before refreshing again.',
      'cooldown_active': 'Cooldown active. Please wait @seconds seconds.',

      'error_occurred': 'An error occurred. Please try again.',

      'sending': 'Sending...',

      'warning': 'Warning',

      'choose_picture': 'Choose picture',
      'change_photo': 'Change photo',
      'remove_photo': 'Remove photo',

      ///Show
      'take_order': 'Show available',
      'waiting_show': 'Show in process',
      'arrived': 'Arrived',
      'completed_show': 'Completed show',
      'waiting': 'Waiting',
      'wait_for_process': 'Waiting for process',
      'confirmed': 'Confirmed',
      'completed': 'Completed',
      'expired': 'Expired',
      'in_job': 'In Job',
      'cancelled': 'Cancelled',
      'new_show': 'New Show',
      'show_quote': 'Quote',

      'code': 'Code',
      'status': 'Status',
      'time': 'Time',
      'location': 'Location',
      'event': 'Event',
      'start_time': 'Start Time',
      'end_time': 'End Time',
      'note': 'Note',
      'no_note': 'No note',
      'price': 'Price',
      'your_price': 'Your Price',

      'total_price': 'Total Price',

      'notification': 'Notification',
      'login_successful': 'Login successful! Welcome, @name.',
      'google_login': 'Continue with Google',
      'apple_login': 'Continue with Apple',
      'apple_login_not_ready': 'Apple login is not configured yet.',

      'pending_order': 'Pending order',
      'confirmed_order': 'Confirmed order',
      'new_applicant': '@count New applicants',
      'new_partner': '@count New partners',
      'waiting_for_response': 'Waiting for response',
      'loading': 'Loading',
      'loading_with_dot': 'Loading...',

      'upload_arrived_photo': 'Upload arrived photo',
      'upload_arrived_photo_desc':
          'Upload a photo to confirm you have arrived at the location.',
      'arrival_photo_required': 'Please upload an arrival photo.',

      'upload_completion_photo': 'Upload completion photo',
      'upload_completion_photo_desc':
          'Upload a photo to confirm the show has been completed.',
      'completion_photo_required': 'Please upload a completion photo.',
      'show_photo_image_too_large': 'Image exceeds 20MB, please choose another',

      'confirm_complete': 'Confirm completion',
      'confirm_complete_message':
          'Are you sure you want to mark this bill as completed?',

      'complete_bill_success': 'The bill has been completed!',
      'insufficient_balance': 'Insufficient balance to complete the bill!',
      'overdue_bill': 'Overdue bill',
      'overdue_bill_workflow_notice':
          'Complete this bill to unlock your partner workflow.',

      ///New Show
      'accept_new_show': ' Accept New Show',
      'accept_new_show_desc': 'View new show in real time.',

      'apply_for_show': 'Quote for Show',
      'price_quote': 'Show price Quote',
      'price_quote_for_show': 'Price Quote for Show #@code',
      'input_price_quote': 'Input your price',

      'invalid_price': 'Please enter a valid price (minimum @min)',
      'invalid_price_max': 'Please enter a valid price (maximum @max)',
      'price_quoted': 'You have quoted for show #@code',
      'failed_to_quote_price':
          'Failed to quote price because you are either banned or have insufficient balance.',
      'quote_error_not_allowed': 'Your account is not allowed to quote prices.',
      'quote_error_insufficient_balance':
          'Your account balance does not meet the minimum requirement to quote for this show.',
      'quote_error_order_not_pending':
          'This order is no longer pending and cannot be quoted.',

      'needs': 'Needs',

      ///messages
      'no_messages': 'No messages yet',
      'no_messages_desc': 'Hire a partner now to chat with them!',
      'no_further_messages': 'No further messages',

      'bill_info': 'Bill information',

      'conversation': 'Conversation',
      'type_a_message': 'Type a message...',

      // show_calendar detail
      'bill_code': 'Bill Code',
      'client': 'Client',
      'category': 'Category',
      'total': 'Total',
      'no_events_today': 'No events',

      'confirmed_bookings': 'Confirmed Bookings',

      ///account
      'general_setting': 'General Setting',
      'more_setting': 'More Setting',

      'my_profile': 'My Profile',
      'introduce': 'Giới thiệu',
      'show_calendar': 'Show Calendar',
      'my_reviews': 'My Reviews',
      'change_password': 'Change Password',
      'current_password': 'Current Password',
      'current_password_hint': 'Enter current password',
      'new_password': 'New Password',
      'new_password_hint': 'Enter new password',
      'confirm_new_password': 'Confirm New Password',
      'confirm_new_password_hint': 'Re-enter new password',
      'password_change_success': 'Password changed successfully',
      'notification_setting': 'Notification Setting',
      'message_setting': 'Message Setting',
      'report_problem': 'Report a Problem',
      'privacy_policy': 'Privacy Policy',
      'logout': 'Logout',

      'add_bank_not_supported':
          'Adding bank card is currently not supported. We only support PayOS to Top up for now!',

      'my_balance_wallet': 'My Wallet Balance',
      'add_balance': 'Add Balance',
      'enter_amount': 'Enter amount to add',
      'add_source': 'Add Source',
      'add_new_bank': 'Add new bank card',
      'save_card': 'Save card',
      'cardholder_name': 'Cardholder Name',
      'cardholder_hint': 'Nguyen Van A',
      'card_number': 'Card Number',
      'card_number_hint': '1234 5678 9012 3456',
      'expire_date': 'Expire Date',
      'cvv': 'CVV',
      'cvv_hint': '123',

      'transaction_history': 'Transaction History',
      'no_transaction_history': 'No Transaction History',
      'no_balance': 'No Balance',
      'no_balance_description_1': 'Your current balance is',
      "no_balance_description_2": "please add balance to your wallet.",

      'deposit': 'Deposit',
      'withdraw': 'Withdraw',
      'transaction_id': 'Transaction ID',
      'reason': 'Reason',
      'balance_change': 'Balance change',

      'change_to_partner': 'Change to partner',
      'change_to_client': 'Change to client',
      'change_to_desc': 'Switch to @role interface?',
      'no_partner_profile': 'You have not registered as a partner yet',
      'switch_role_too_fast':
          'You are switching roles too fast, please wait a moment and try again.',

      // Payment Result Screen
      'payment_order_code': 'Order Code',
      'back_to_home': 'Back to Home',
      'payment_success_title': 'Payment Successful!',
      'payment_success_subtitle':
          'Your transaction was processed successfully. Your wallet balance will be updated shortly.',
      'payment_pending_title': 'Awaiting Confirmation',
      'payment_pending_subtitle':
          'Your transaction is pending confirmation. Please check back in a few minutes.',
      'payment_processing_title': 'Processing...',
      'payment_processing_subtitle':
          'The system is processing your transaction. Please do not close the app.',
      'payment_cancelled_title': 'Transaction Cancelled',
      'payment_cancelled_subtitle':
          'The transaction was cancelled or payment was unsuccessful. Please try again.',
      'payment_confirming': 'Confirming payment...',
      'payment_new_balance': 'New balance:',

      'stage_name': 'Stage name',
      'stage_name_hint': 'Enter your stage name',

      'basic_info': 'Basic info',
      'partner_info': 'Partner info',
      'joined': 'Joined',

      'bio': 'Bio',
      'bio_hint': 'Tell us about yourself and your services...',

      'id_verification': 'Identity Verification',
      'id_card': 'ID Card',
      'id_number': 'ID Number',

      'province': 'City',
      'district': 'District',
      'select_province_first': 'Please select city first',
      'select_province': 'Select City',
      'ward': 'Ward',
      'select_district': 'Select ward',

      'selfie_image': 'Selfie Image',
      'identity_card_image_front': 'Identity Card Image Front',
      'identity_card_image_back': 'Identity Card Image Back',

      'profile_updated': 'Profile has been updated!',

      'logout_title': 'Logout',
      'logout_message': 'Are you sure you want to logout?',

      'delete_account': 'Delete Account',
      'delete_account_title': 'Delete Account',
      'delete_account_message':
          'This action cannot be undone. Please enter your password to confirm.',
      'password_required': 'Please enter your password.',
      'review_comment': 'Review comment',
      'no_review_comment': 'The client has not left a comment.',
      'recommendation': 'Recommendation',
      'rating_details': 'Rating details',
      'no_partner_reviews': 'No reviews yet',
      'no_partner_reviews_desc':
          'Customer reviews will appear here after they are submitted.',

      ///my services
      'my_services': 'My Services',
      'service_areas': 'Service Areas',
      'select_service_area': 'Select service area',
      'selected_service_areas': 'Selected service areas',
      'select_service_area_wards': 'Select wards/service areas',
      'service_area_count': '@count service areas selected',
      'service_areas_saved': 'Service areas saved successfully!',
      'no_service_areas': 'No service areas selected yet',
      'load_more_service_areas': 'Load more areas',
      'search_service_area_to_remove': 'Search areas to remove',
      'no_matching_service_areas': 'No matching service areas',
      'clear_all': 'Clear all',
      'select_all_city_wards': 'Select all',
      'unselect_city_wards': 'Unselect city',
      'ward_count': '@count wards',
      'unknown_province': 'Unknown city',
      'add_service': 'Add Service',
      'add_service_subtitle':
          'Add your service. Service introduction is for admin review only and will not be shown to customers',
      'edit_service_subtitle':
          'Service category, currently does not support changing introduction',
      'no_services': 'You have no services yet',
      'manage_media': 'Manage media',
      'service_media_info': 'Introduce your service for admin',
      'select_category': 'Select category',
      'service_created': 'Service created successfully!',
      'images_count': 'Images',
      'service_images': 'Service images for customers',
      'no_media_yet': 'No media yet',
      'tap_add_media_hint':
          'Tap the "Add media" button to let admin review your service faster.',
      'tap_add_images_hint':
          'Tap the "Add images" button to add images for your service. These images will be shown to customers when they view your service.',
      'media_required': 'Please add at least 1 media.',
      'media_item': 'Media',
      'media_url': 'Video URL',
      'media_name': 'Video name',
      'media_description': 'Description',
      'media_name_hint': 'e.g. Service introduction',
      'media_description_hint': 'Brief description of the video...',
      'manage_service_images': 'Service Images',
      'no_images_yet': 'No images yet',
      'add_images': 'Add Images',
      'uploading_images': 'Uploading images...',
      'images_limit_reached': 'Limit of 10 images reached',
      'image_format_not_supported':
          'Unsupported image format, please choose PNG, JPG, JPEG, or WEBP',
      'image_too_large': 'Image exceeds 5MB, please choose another',
      'avatar_image_too_large':
          'Avatar image exceeds 10MB, please choose another',
      'profile_image_too_large': 'Image exceeds 10MB, please choose another',
      'delete_image_confirm_title': 'Delete image?',
      'delete_image_confirm_desc':
          'This image will be permanently deleted and cannot be recovered.',

      ///Statistics
      'revenue_statistics': 'Revenue Statistics',
      'monthly_revenue': 'Monthly Revenue',
      'last_12_months': 'Last 12 Months',
      'overview': 'Overview',
      'number_of_customers': 'Number of Customers',
      'satisfaction_rate': 'Satisfaction Rate',
      'revenue': 'Revenue',
      'orders_processed': 'Orders Processed',
      'top_services': 'Top Services',

      ///Statuses
      'success': 'Success',
      'failed': 'Failed',
      'error': 'Error',
      'info': 'Information',

      'approved': 'Approved',
      'rejected': 'Rejected',
      'pending': 'Pending',

      'pending_status': 'Pending',
      'paid_status': 'Paid',
      'cancelled_status': 'Cancelled',

      'forbidden': 'Forbidden',
      'not_found': 'Not Found',
      'invalid_request': 'Invalid Request',
      'load_data_failed': 'Failed to load data',
      'update_failed': 'Update failed',

      ///times
      'just_now': 'just now',
      'minute_ago': '@count minute ago',
      'minutes_ago': '@count minutes ago',
      'hour_ago': '@count hour ago',
      'hours_ago': '@count hours ago',
      'day_ago': '@count day ago',
      'days_ago': '@count days ago',
      'month_ago': '@count month ago',
      'months_ago': '@count months ago',
      'year_ago': '@count year ago',
      'years_ago': '@count years ago',

      ///buttons
      'next': 'Next',
      'register': 'Register',
      'login': 'Login',
      'start_now': 'Start Now',
      'start': 'Start',
      'previous': 'Previous',
      'skip': 'Skip',
      'cancel': 'Cancel',
      'done': 'Done',
      'confirm': 'Confirm',
      'take_photo': 'Take Photo',
      'complete': 'Complete',
      'edit_profile': 'Edit Profile',
      'save': 'Save',
      'edit': 'Edit',
      'delete': 'Delete',
      'enter': 'Enter',
      'add': 'Add',
      'add_media': 'Add Media',
      'update': 'Update',
      'tap_to_change_avatar': 'Tap to change avatar',

      /// Asset Order Detail
      'asset_order_detail_title': 'Design Order Detail',
      'asset_order_details': 'Order Information',
      'order_id': 'Order ID',
      'updated_at_label': 'Updated',
      'payment_method': 'Payment Method',
      'design_price': 'Design Price',
      'tax': 'Tax',
      'final_total': 'Final Total',
      'download_zip': 'Download ZIP',
      'download': 'Download',
      'download_starting': 'Preparing download...',
      'repay': 'Repay',

      // Report bottom sheet
      'report_bill_title': 'Report Issue',
      'report_user_title': 'Report User',
      'report_dialog_description':
          'Please provide details about the issue you are experiencing. We will review and handle it as soon as possible.',
      'report_title_label': 'Title',
      'report_title_hint': 'Enter report title',
      'report_desc_label': 'Description',
      'report_desc_hint': 'Describe the issue clearly...',
      'report': 'Report',
      'report_this_bill': 'Report this order',
      'submit_report': 'Submit Report',
      'report_success_message': 'Report submitted successfully!',
      'report_failed': 'Failed to submit report. Please try again.',

      // partner show filter
      'filter_orders': 'Filter Orders',
      'search_orders_hint': 'Search by code, client, address...',
      'date_filter_label': 'Filter by Event Date',
      'date_all': 'All',
      'date_today': 'Today',
      'date_this_week': 'This Week',
      'date_this_month': 'This Month',
      'updated_filter_label': 'Recent Activity',
      'updated_all': 'All',
      'updated_today': 'Today',
      'updated_last_24_hours': 'Last 24 hours',
      'updated_last_3_days': 'Last 3 days',
      'updated_last_7_days': 'Last 7 days',
      'updated_last_30_days': 'Last 30 days',
      'sort_recent_activity': 'Latest activity',
      'sort_label': 'Sort by',
      'sort_date_asc': 'Date ↑',
      'sort_date_desc': 'Date ↓',
      'sort_price_asc': 'Price ↑',
      'sort_price_desc': 'Price ↓',
      'apply_filter': 'Apply',
      'clear_filter': 'Clear Filter',
      'no_filter_results': 'No orders match the current filter',

      //dev
      'in_dev': 'Feature in development',

      'camera_access_required': 'Camera Access Required',
      'camera_permission_denied_desc':
          'You previously denied camera access. To take a photo, please go to Settings and enable camera permission for this app.',
      'microphone_access_required': 'Microphone Access Required',
      'microphone_permission_denied_desc':
          'You previously denied microphone access. To make and receive calls, please go to Settings and enable microphone permission for this app.',
      'open_settings': 'Open Settings',
    },
  };
}
