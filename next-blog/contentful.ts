import { createClient as createContentfulClient } from 'contentful'

export const createClient = () => {
  const space = process.env.CONTENTFUL_SPACE_ID
  const accessToken = process.env.CONTENTFUL_ACCESS_TOKEN

  if (!space || !accessToken) {
    throw new Error('Set CONTENTFUL_SPACE_ID and CONTENTFUL_ACCESS_TOKEN to use Contentful.')
  }

  return createContentfulClient({ space, accessToken })
}
