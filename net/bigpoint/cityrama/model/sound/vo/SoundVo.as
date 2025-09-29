package net.bigpoint.cityrama.model.sound.vo
{
   import flash.media.Sound;
   import flash.media.SoundChannel;
   
   public class SoundVo
   {
      public var sound:Sound;
      
      public var channel:SoundChannel;
      
      public var loop:Boolean;
      
      public var type:String;
      
      public function SoundVo()
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_)
         {
            super();
         }
      }
   }
}

