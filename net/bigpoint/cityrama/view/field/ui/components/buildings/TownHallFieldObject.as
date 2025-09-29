package net.bigpoint.cityrama.view.field.ui.components.buildings
{
   import net.bigpoint.cityrama.model.field.vo.TownHallFieldObjectVo;
   import net.bigpoint.cityrama.view.field.ui.components.fieldObjects.BillboardAssetsReferenceHolder;
   import net.bigpoint.cityrama.view.field.ui.components.fieldObjects.managers.BuildUpManagerDefault;
   import net.bigpoint.cityrama.view.field.ui.components.fieldObjects.managers.TownHallAnimationManager;
   import net.bigpoint.cityrama.view.field.ui.components.interfaces.IBuildUpManagerImplementation;
   
   public class TownHallFieldObject extends ActivatorFieldObject implements IBuildUpManagerImplementation
   {
      public function TownHallFieldObject(param1:BillboardAssetsReferenceHolder, param2:TownHallFieldObjectVo)
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         if(_loc3_ || Boolean(param2))
         {
            super(param1,param2);
            if(_loc3_ || Boolean(this))
            {
               _hasBasement = true;
               if(!_loc4_)
               {
                  this.prepareBuildUpManager();
                  if(_loc4_)
                  {
                  }
               }
            }
            §§goto(addr50);
         }
         this.changeInteractionstate(true);
         addr50:
      }
      
      public function prepareBuildUpManager() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!(_loc2_ && _loc1_))
         {
            if(_buildUpManager == null)
            {
               if(_loc1_)
               {
               }
               §§goto(addr46);
            }
            §§goto(addr38);
         }
         _buildUpManager = new BuildUpManagerDefault();
         if(_loc1_)
         {
            addr38:
            _buildUpManager.prepare(billboardObjectVo,super._billbordObjectContainer,super._assetCollection.buildUpAssets);
            §§goto(addr46);
         }
         addr46:
      }
      
      public function invalidateBuildUpManager() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_)
         {
            _buildUpManager.invalidate();
            if(!_loc2_)
            {
               if(_basementViewManager != null)
               {
                  if(_loc1_ || Boolean(this))
                  {
                     invalidateBasementViewManager(true);
                     if(_loc1_ || _loc2_)
                     {
                     }
                     addr51:
                     invalidateIconStateManager();
                  }
               }
            }
            if(_iconStateManager != null)
            {
               if(!_loc2_)
               {
                  §§goto(addr51);
               }
            }
         }
      }
      
      override public function prepareAnimationSlotManager() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_ || Boolean(this))
         {
            if(_animationSlotManager == null)
            {
               if(_loc2_ && _loc1_)
               {
               }
               §§goto(addr62);
            }
            §§goto(addr55);
         }
         _animationSlotManager = new TownHallAnimationManager();
         if(_loc1_ || _loc1_)
         {
            addr55:
            _animationSlotManager.prepareAnimationSlotManager(billboardObjectVo,super._billbordObjectContainer,super._productionAnimationContainer);
            §§goto(addr62);
         }
         addr62:
      }
      
      public function get townHallFieldObjectVo() : TownHallFieldObjectVo
      {
         return _data as TownHallFieldObjectVo;
      }
      
      override public function changeInteractionstate(param1:Boolean) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && Boolean(this)))
         {
            _hitzoneContainer.mouseEnabled = param1;
            if(!_loc3_)
            {
               _iconContainer.mouseEnabled = param1;
            }
         }
      }
   }
}

