package net.bigpoint.cityrama.model.miniLayer.vo
{
   import mx.collections.ArrayCollection;
   import net.bigpoint.cityrama.model.common.vo.RewardItemComponentVo;
   import net.bigpoint.cityrama.model.detailViews.vo.DropInfoVo;
   
   public class CityWheelRewardLayerVo
   {
      private var _drawnRewards:ArrayCollection;
      
      private var _rewardDrops:Vector.<DropInfoVo>;
      
      public function CityWheelRewardLayerVo()
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!_loc1_)
         {
            super();
         }
      }
      
      public function get drawnRewards() : ArrayCollection
      {
         return this._drawnRewards;
      }
      
      public function set drawnRewards(param1:ArrayCollection) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || _loc3_)
         {
            this._drawnRewards = param1;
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
      
      public function get drawnRewardsAsVector() : Vector.<RewardItemComponentVo>
      {
         var _loc5_:Boolean = true;
         var _loc6_:Boolean = false;
         var _loc1_:Vector.<RewardItemComponentVo> = null;
         var _loc2_:RewardItemComponentVo = null;
         if(_loc5_)
         {
            if(!this.drawnRewards)
            {
            }
            §§goto(addr75);
         }
         _loc1_ = new Vector.<RewardItemComponentVo>();
         for each(_loc2_ in this.drawnRewards)
         {
            if(_loc5_ || Boolean(_loc2_))
            {
               _loc1_.push(_loc2_);
            }
         }
         if(!_loc6_)
         {
            return _loc1_;
         }
         addr75:
         return null;
      }
   }
}

