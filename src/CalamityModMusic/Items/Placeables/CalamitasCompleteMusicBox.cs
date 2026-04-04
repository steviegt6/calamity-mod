using Terraria.ModLoader;

namespace CalamityModMusic.Items.Placeables
{
    public class CalamitasCompleteMusicBox : MusicBox
    {
        public override int MusicBoxTile => ModContent.TileType<Tiles.CalamitasCompleteMusicBox>();
		public override string MusicFilePath => "Sounds/Music/CalamitasComplete";

        public override void SetDefaults()
        {
            base.SetDefaults();
            // Full "Stained, Brutal Calamity" box obtainable by exhuming one of Calamitas' boxes
            if (ModLoader.HasMod("CalamityMod"))
                ModLoader.GetMod("CalamityMod").Call("MakeItemExhumable", ModContent.ItemType<CalamitasPhase1MusicBox>(), Type);
                ModLoader.GetMod("CalamityMod").Call("MakeItemExhumable", ModContent.ItemType<CalamitasPhase2MusicBox>(), Type);
                ModLoader.GetMod("CalamityMod").Call("MakeItemExhumable", ModContent.ItemType<CalamitasPhase3MusicBox>(), Type);
                ModLoader.GetMod("CalamityMod").Call("MakeItemExhumable", ModContent.ItemType<CalamitasDefeatMusicBox>(), Type);
        }
    }
}
