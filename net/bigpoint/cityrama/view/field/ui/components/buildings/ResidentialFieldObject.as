package net.bigpoint.cityrama.view.field.ui.components.buildings
{
   import net.bigpoint.cityrama.model.field.interfaces.ITimerInterest;
   import net.bigpoint.cityrama.model.field.vo.ResidentialFieldObjectVo;
   import net.bigpoint.cityrama.view.field.ui.components.fieldObjects.BillboardAssetsReferenceHolder;
   import net.bigpoint.cityrama.view.field.ui.components.fieldObjects.BillboardObject;
   import net.bigpoint.cityrama.view.field.ui.components.fieldObjects.managers.BuildUpManagerDefault;
   import net.bigpoint.cityrama.view.field.ui.components.interfaces.IBuildUpManagerImplementation;
   
   public class ResidentialFieldObject extends BillboardObject implements IBuildUpManagerImplementation, ITimerInterest
   {
      public function ResidentialFieldObject(param1:BillboardAssetsReferenceHolder, param2:ResidentialFieldObjectVo)
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         if(!_loc4_)
         {
            super(param1,param2);
            if(_loc4_)
            {
            }
            §§goto(addr23);
         }
         this.prepareBuildUpManager();
         addr23:
      }
      
      public function tick(param1:Number) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            this.billboardObjectVo.currentTimeStamp = param1;
            if(_loc3_ || _loc2_)
            {
               if(billboardObjectVo.currentMode != "")
               {
                  if(_loc3_)
                  {
                     if(this.residentialFieldObjectVo.percentageOfRemainingTimer)
                     {
                        if(_loc3_ || _loc3_)
                        {
                        }
                     }
                  }
               }
            }
            §§goto(addr53);
         }
         invalidateIconStateManager();
         addr53:
      }
      
      public function prepareBuildUpManager() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!(_loc2_ && _loc2_))
         {
            if(_buildUpManager == null)
            {
               if(_loc1_)
               {
                  _buildUpManager = new BuildUpManagerDefault();
                  if(_loc1_)
                  {
                  }
               }
            }
            §§goto(addr46);
         }
         _buildUpManager.prepare(billboardObjectVo,super._billbordObjectContainer,super._assetCollection.buildUpAssets);
         addr46:
      }
      
      public function invalidateBuildUpManager() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!(_loc1_ && Boolean(this)))
         {
            _buildUpManager.invalidate();
            if(!(_loc1_ && Boolean(this)))
            {
               if(_basementViewManager != null)
               {
                  if(_loc1_ && Boolean(this))
                  {
                  }
               }
               §§goto(addr50);
            }
         }
         invalidateBasementViewManager(true);
         addr50:
      }
      
      public function get residentialFieldObjectVo() : ResidentialFieldObjectVo
      {
         return _data as ResidentialFieldObjectVo;
      }
   }
}

