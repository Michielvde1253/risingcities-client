package net.bigpoint.cityrama.view.emergencyBook.ui.components
{
   import mx.binding.BindingManager;
   import mx.core.IFlexModuleFactory;
   import mx.core.IStateClient2;
   import mx.events.PropertyChangeEvent;
   import mx.states.State;
   import net.bigpoint.cityrama.model.emergencyLayer.vo.EmergencyZoneLayerVo;
   import net.bigpoint.cityrama.view.common.components.BriskImageDynaLib;
   import net.bigpoint.util.RandomUtilities;
   import spark.components.Group;
   
   public class SideEmergencyPictureComponent extends Group implements IStateClient2
   {
      private var _627338065emergencyLargeImage:BriskImageDynaLib;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      private var _data:EmergencyZoneLayerVo;
      
      private var _dataIsDirty:Boolean = false;
      
      public function SideEmergencyPictureComponent()
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!_loc1_)
         {
            super();
            if(!(_loc1_ && Boolean(this)))
            {
               mx_internal::_document = this;
               if(!(_loc1_ && _loc1_))
               {
                  this.mxmlContent = [this._SideEmergencyPictureComponent_Group2_c()];
                  if(_loc2_)
                  {
                  }
                  addr65:
                  states = [new State({
                     "name":"normal",
                     "overrides":[]
                  }),new State({
                     "name":"disabled",
                     "overrides":[]
                  })];
               }
            }
            §§goto(addr82);
         }
         this.currentState = "normal";
         if(_loc2_)
         {
            §§goto(addr65);
         }
         addr82:
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            super.moduleFactory = param1;
            if(_loc3_)
            {
            }
            §§goto(addr41);
         }
         if(this.__moduleFactoryInitialized)
         {
            if(!_loc2_)
            {
               return;
            }
         }
         else
         {
            §§goto(addr41);
         }
         addr41:
         this.__moduleFactoryInitialized = true;
      }
      
      override public function initialize() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_ || _loc1_)
         {
            super.initialize();
         }
      }
      
      public function set data(param1:EmergencyZoneLayerVo) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || Boolean(param1))
         {
            if(!RandomUtilities.isEqual(param1,this._data))
            {
               if(_loc2_)
               {
               }
            }
            §§goto(addr48);
         }
         this._data = param1;
         if(_loc3_)
         {
            this._dataIsDirty = true;
            if(!_loc2_)
            {
               invalidateProperties();
            }
         }
         addr48:
      }
      
      override protected function commitProperties() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_)
         {
            if(this._dataIsDirty)
            {
               if(_loc2_ || _loc2_)
               {
                  this._dataIsDirty = false;
                  if(_loc2_ || _loc1_)
                  {
                  }
                  addr108:
                  this.emergencyLargeImage.dynaBmpSourceName = this._data.emergencyImage;
                  addr103:
               }
               §§push(this.emergencyLargeImage);
               if(!(_loc1_ && _loc2_))
               {
                  §§push(this._data);
                  if(_loc2_ || Boolean(this))
                  {
                     §§push(§§pop().emergencySWF);
                     if(!(_loc1_ && Boolean(this)))
                     {
                        §§pop().dynaSWFFileName = §§pop();
                        if(_loc2_ || Boolean(this))
                        {
                        }
                        §§goto(addr103);
                     }
                     §§goto(addr108);
                  }
                  addr92:
                  §§push(§§pop().emergencyLib);
                  if(!(_loc1_ && _loc1_))
                  {
                     §§pop().dynaLibName = §§pop();
                     if(!_loc1_)
                     {
                        §§goto(addr108);
                     }
                  }
                  §§goto(addr108);
               }
               addr88:
               §§push(this._data);
               if(!_loc1_)
               {
                  §§goto(addr92);
               }
               §§goto(addr108);
            }
            return;
         }
         §§push(this.emergencyLargeImage);
         if(!_loc1_)
         {
            §§goto(addr88);
         }
         §§goto(addr108);
      }
      
      private function _SideEmergencyPictureComponent_Group2_c() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(_loc2_)
         {
            _loc1_.top = 68;
            if(_loc2_)
            {
            }
            §§goto(addr67);
         }
         _loc1_.horizontalCenter = 0;
         if(!(_loc3_ && Boolean(this)))
         {
            _loc1_.mxmlContent = [this._SideEmergencyPictureComponent_BriskImageDynaLib1_c(),this._SideEmergencyPictureComponent_BriskImageDynaLib2_i()];
            if(!(_loc3_ && Boolean(_loc1_)))
            {
               if(!_loc1_.document)
               {
                  if(!_loc3_)
                  {
                     §§goto(addr67);
                  }
               }
            }
         }
         addr67:
         _loc1_.document = this;
         return _loc1_;
      }
      
      private function _SideEmergencyPictureComponent_BriskImageDynaLib1_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc2_ && Boolean(this)))
         {
            _loc1_.dynaLibName = "gui_popups_questPopup";
            if(!(_loc2_ && Boolean(this)))
            {
               _loc1_.dynaBmpSourceName = "quest_polaroidframe";
               if(!_loc2_)
               {
                  _loc1_.width = 188;
                  if(_loc2_ && _loc3_)
                  {
                  }
                  §§goto(addr77);
               }
               _loc1_.height = 229;
               if(_loc2_)
               {
               }
               §§goto(addr74);
            }
         }
         if(!_loc1_.document)
         {
            if(!_loc2_)
            {
               addr74:
               _loc1_.document = this;
               §§goto(addr77);
            }
         }
         addr77:
         return _loc1_;
      }
      
      private function _SideEmergencyPictureComponent_BriskImageDynaLib2_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!_loc3_)
         {
            _loc1_.horizontalCenter = -1;
            if(_loc3_)
            {
            }
            §§goto(addr58);
         }
         _loc1_.verticalCenter = -1;
         if(_loc2_)
         {
            _loc1_.id = "emergencyLargeImage";
            if(_loc3_)
            {
            }
            §§goto(addr73);
         }
         if(!_loc1_.document)
         {
            if(!(_loc3_ && Boolean(_loc1_)))
            {
               §§goto(addr58);
            }
            addr58:
            _loc1_.document = this;
            if(_loc2_ || _loc3_)
            {
               addr68:
               this.emergencyLargeImage = _loc1_;
               if(_loc2_)
               {
                  addr73:
                  BindingManager.executeBindings(this,"emergencyLargeImage",this.emergencyLargeImage);
               }
            }
            return _loc1_;
         }
         §§goto(addr68);
      }
      
      [Bindable(event="propertyChange")]
      public function get emergencyLargeImage() : BriskImageDynaLib
      {
         return this._627338065emergencyLargeImage;
      }
      
      public function set emergencyLargeImage(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._627338065emergencyLargeImage;
         if(_loc3_ || Boolean(_loc2_))
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ || Boolean(this))
               {
               }
               addr53:
               if(this.hasEventListener("propertyChange"))
               {
                  if(!(_loc4_ && Boolean(this)))
                  {
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"emergencyLargeImage",_loc2_,param1));
                  }
               }
            }
            §§goto(addr72);
         }
         this._627338065emergencyLargeImage = param1;
         if(!_loc4_)
         {
            §§goto(addr53);
         }
         addr72:
      }
   }
}

