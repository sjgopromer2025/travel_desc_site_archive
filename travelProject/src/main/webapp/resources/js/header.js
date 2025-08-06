$(function () {
    const isLoggedIn = $('body').data('login') === true;

    $('.write-post-btn').on('click', function () {
        if (isLoggedIn) {
            location.href = '/post/write';
        } else {
            alert('로그인이 필요합니다.');
            location.href = '/user/login';
        }
    });

    $('.logout-btn').on('click', function () {
        location.href = '/user/logout';
    });

    $('.login-btn').on('click', function () {
        location.href = '/user/login';
    });

    $('.signup-btn').on('click', function () {
        location.href = '/user/register';
    });
});
