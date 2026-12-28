# Publishing the Unity plugin

1. Update the SDK version and changelog. Export all three packages and check
   that each embedded `Assets/package.json` and `UnityLibraryVersion` matches
   the intended version. `make release` exports only `amplitude-unity.unitypackage`.
2. Review and merge the three packages together on `main`. Submit the corresponding
   changes to `main-without-edm` and `main-without-edm-and-dependency` through
   separate pull requests.
3. Check out the reviewed commit on `main` and run this command from the
   repository root. It prints the path of a new local directory containing
   the three files from Git and a `notes.md` file with their SHA-256 checksums.

   ```sh
   sh scripts/prepare-release.sh HEAD
   ```

4. Confirm release immutability is enabled in the repository settings. Create
   a **draft** GitHub release with a new version tag targeting the exact commit
   in `notes.md`. Add the changelog entry and paste the contents of `notes.md`
   into the description. Attach only the three staged `.unitypackage` files.
5. Before publishing, confirm the target commit and compare all three draft
   asset digests with the local checksums. If anything differs, stop and
   correct the draft. Once published, the assets and tag are locked.
6. Confirm the release shows **Immutable** and **Latest** on GitHub. Download
   the packages and run `shasum -a 256 *.unitypackage` in a clean download
   directory to check them against the reviewed checksums.
