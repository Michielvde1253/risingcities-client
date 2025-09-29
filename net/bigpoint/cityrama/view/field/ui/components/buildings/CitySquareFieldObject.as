package net.bigpoint.cityrama.view.field.ui.components.buildings
{
   import flash.display.DisplayObjectContainer;
   import net.bigpoint.cityrama.errorHandling.errors.RamaCityError;
   import net.bigpoint.cityrama.model.field.vo.CitySquareFieldObjectVo;
   import net.bigpoint.cityrama.model.field.vo.SpecialFieldObjectVo;
   import net.bigpoint.cityrama.view.field.ui.components.fieldObjects.BillboardAssetsReferenceHolder;
   import net.bigpoint.cityrama.view.field.ui.components.fieldObjects.managers.EstablishedManagerCitySquare;
   import net.bigpoint.cityrama.view.field.ui.components.fieldObjects.managers.IconStateCitySquareManager;
   
   public class CitySquareFieldObject extends SpecialFieldObject
   {
      private var _billboardContainerAdded:Boolean;
      
      public function CitySquareFieldObject(param1:BillboardAssetsReferenceHolder, param2:SpecialFieldObjectVo)
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         if(_loc3_)
         {
            super(param1,param2);
         }
      }
      
      override public function invalidateEstablishedManager() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_)
         {
            _establishedManager.invalidate();
            if(_loc1_)
            {
            }
            §§goto(addr36);
         }
         if(_basementViewManager != null)
         {
            if(!(_loc2_ && Boolean(this)))
            {
               §§goto(addr36);
            }
         }
         addr36:
         invalidateBasementViewManager(true);
      }
      
      override public function prepareEstablishedManager() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!(_loc2_ && _loc1_))
         {
            if(_establishedManager == null)
            {
               if(!(_loc2_ && Boolean(this)))
               {
                  if(_hitzoneAssistant == null)
                  {
                     if(_loc2_ && _loc1_)
                     {
                     }
                  }
                  addr85:
                  _establishedManager = new EstablishedManagerCitySquare();
                  if(!(_loc2_ && _loc2_))
                  {
                     addr96:
                     _establishedManager.prepare(billboardObjectVo,_billbordObjectContainer,_assetCollection.mainAsset);
                  }
               }
               throw new RamaCityError("Please instantiate _hitzoneAssistant first");
            }
            §§goto(addr102);
         }
         if(!this._billboardContainerAdded)
         {
            if(_loc1_)
            {
               this._billboardContainerAdded = true;
               if(!(_loc2_ && Boolean(this)))
               {
                  addContainer(_billbordObjectContainer);
                  if(_loc1_)
                  {
                  }
               }
               addr102:
               return;
            }
            §§goto(addr96);
         }
         §§goto(addr85);
      }
      
      override public function prepareIconStateManager() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!_loc2_)
         {
            if(_iconStateManager == null)
            {
               if(!(_loc2_ && _loc2_))
               {
                  _iconStateManager = new IconStateCitySquareManager();
                  if(_loc2_ && _loc1_)
                  {
                  }
                  §§goto(addr48);
               }
            }
         }
         _iconStateManager.prepareIconStateManager(billboardObjectVo,_iconContainer,_billbordObjectContainer);
         addr48:
      }
      
      override public function invalidateIconStateManager(param1:Boolean = false) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            super.invalidateIconStateManager(param1);
         }
      }
      
      public function get citySquareFieldObjectVo() : CitySquareFieldObjectVo
      {
         return CitySquareFieldObjectVo(_data);
      }
      
      public function changeInfieldAsset(param1:DisplayObjectContainer) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || Boolean(param1))
         {
            _assetCollection.mainAsset = param1;
            if(_loc3_)
            {
            }
            §§goto(addr44);
         }
         _establishedManager = null;
         if(_loc2_ || _loc3_)
         {
            this.prepareEstablishedManager();
         }
         addr44:
      }
   }
}

