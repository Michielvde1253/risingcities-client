package net.bigpoint.cityrama.view.field.ui.components.buildings
{
   import net.bigpoint.cityrama.model.field.interfaces.ITimerInterest;
   import net.bigpoint.cityrama.model.field.vo.ProductionFieldObjectVo;
   import net.bigpoint.cityrama.view.field.ui.components.fieldObjects.BillboardAssetsReferenceHolder;
   import net.bigpoint.cityrama.view.field.ui.components.fieldObjects.BillboardObject;
   import net.bigpoint.cityrama.view.field.ui.components.fieldObjects.managers.BuildUpManagerDefault;
   import net.bigpoint.cityrama.view.field.ui.components.fieldObjects.managers.ProductionSlotManager;
   import net.bigpoint.cityrama.view.field.ui.components.interfaces.IBuildUpManagerImplementation;
   import net.bigpoint.cityrama.view.field.ui.components.interfaces.IProductionSlot;
   import net.bigpoint.cityrama.view.field.ui.components.interfaces.IProductionSlotManager;
   
   public class ProductionFieldObject extends BillboardObject implements IBuildUpManagerImplementation, IProductionSlot, ITimerInterest
   {
      protected var _productionSlotManager:IProductionSlotManager;
      
      private var _currenEventGfxIdForInformationFloater:Number;
      
      public function ProductionFieldObject(param1:BillboardAssetsReferenceHolder, param2:ProductionFieldObjectVo)
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         if(_loc3_)
         {
            super(param1,param2);
            if(_loc3_)
            {
               this.prepareProductionSlotManager();
               if(_loc3_)
               {
               }
               §§goto(addr43);
            }
            this.prepareBuildUpManager();
            if(_loc4_ && Boolean(param2))
            {
            }
            §§goto(addr43);
         }
         prepareAnimationSlotManager();
         addr43:
      }
      
      public function prepareBuildUpManager() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!(_loc1_ && Boolean(this)))
         {
            if(_buildUpManager == null)
            {
               if(_loc2_ || _loc1_)
               {
               }
               addr56:
               _buildUpManager.prepare(billboardObjectVo,super._billbordObjectContainer,super._assetCollection.buildUpAssets);
            }
            §§goto(addr64);
         }
         _buildUpManager = new BuildUpManagerDefault();
         if(_loc2_ || Boolean(this))
         {
            §§goto(addr56);
         }
         addr64:
      }
      
      public function prepareProductionSlotManager() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_)
         {
            §§push(this._productionSlotManager);
            if(_loc2_)
            {
               if(§§pop() == null)
               {
                  if(_loc2_ || Boolean(this))
                  {
                     this._productionSlotManager = new ProductionSlotManager();
                     if(_loc1_)
                     {
                     }
                  }
               }
               §§push(this._productionSlotManager);
            }
            §§pop().prepareProductionSlotManager(this.productionFieldObjectVo,super._billbordObjectContainer,super._assetCollection.mainAsset);
         }
      }
      
      public function invalidateBuildUpManager() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_ || Boolean(this))
         {
            _buildUpManager.invalidate();
            if(_loc1_)
            {
            }
            §§goto(addr36);
         }
         if(_basementViewManager != null)
         {
            if(!_loc2_)
            {
               §§goto(addr36);
            }
         }
         addr36:
         invalidateBasementViewManager(true);
      }
      
      public function invalidateProductionSlotManager() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_)
         {
            this._productionSlotManager.invalidateProductionSlotManager();
         }
      }
      
      public function get productionFieldObjectVo() : ProductionFieldObjectVo
      {
         return super.billboardObjectVo as ProductionFieldObjectVo;
      }
      
      public function tick(param1:Number) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            this.billboardObjectVo.currentTimeStamp = param1;
            if(!_loc2_)
            {
               if(billboardObjectVo.currentMode != "")
               {
                  if(_loc2_)
                  {
                  }
               }
               §§goto(addr48);
            }
            §§goto(addr46);
         }
         if(this.productionFieldObjectVo.percentageOfRemainingTimer)
         {
            if(_loc3_ || Boolean(this))
            {
               addr46:
               invalidateIconStateManager();
               §§goto(addr48);
            }
         }
         addr48:
      }
   }
}

