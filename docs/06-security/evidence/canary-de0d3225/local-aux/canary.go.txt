// Package cr007canary 是 CR-007 G404 金絲雀假樣本（樣本沿用 CR-005／CR-006），驗證 sast-gosec 紅燈後即刪分支，不合併。
package cr007canary

import "math/rand"

const alphabet = "abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789"

// NewToken 故意以 math/rand 產生 token（G404：弱亂數）。
func NewToken(n int) string {
	b := make([]byte, n)
	for i := range b {
		b[i] = alphabet[rand.Intn(len(alphabet))]
	}
	return string(b)
}
