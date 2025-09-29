package net.bigpoint.cityrama.model.level.vo
{
   import mx.collections.ArrayCollection;
   import net.bigpoint.cityrama.model.detailViews.vo.DropInfoVo;
   
   public class LevelUpVo
   {
      private var _level:Number;
      
      private var _rewards:ArrayCollection;
      
      private var _rewardDrops:Vector.<DropInfoVo>;
      
      public function LevelUpVo()
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_ || _loc2_)
         {
            super();
            if(_loc1_)
            {
            }
            §§goto(addr30);
         }
         this._rewardDrops = new Vector.<DropInfoVo>();
         addr30:
      }
      
      public function get level() : Number
      {
         return this._level;
      }
      
      public function set level(param1:Number) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && _loc3_))
         {
            this._level = param1;
         }
      }
      
      public function get rewards() : ArrayCollection
      {
         return this._rewards;
      }
      
      public function set rewards(param1:ArrayCollection) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && _loc2_))
         {
            this._rewards = param1;
         }
      }
      
      public function get rewardDrops() : Vector.<DropInfoVo>
      {
         return this._rewardDrops;
      }
      
      public function set rewardDrops(param1:Vector.<DropInfoVo>) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            this._rewardDrops = param1;
         }
      }
   }
}

