package net.bigpoint.cityrama.view.residentialBook.ui.skins
{
   import mx.binding.BindingManager;
   import mx.core.IFlexModuleFactory;
   import mx.core.IStateClient2;
   import mx.events.PropertyChangeEvent;
   import mx.states.SetProperty;
   import mx.states.State;
   import net.bigpoint.cityrama.view.common.components.BriskImageDynaLib;
   import net.bigpoint.cityrama.view.residentialBook.ui.components.ImprovementSlotComponent;
   import spark.components.Group;
   import spark.skins.SparkSkin;
   
   public class ImprovementSlotFreeSkin extends SparkSkin implements IStateClient2
   {
      private var _1333604737_ImprovementSlotFreeSkin_BriskImageDynaLib1:BriskImageDynaLib;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      private var _213507019hostComponent:ImprovementSlotComponent;
      
      public function ImprovementSlotFreeSkin()
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!(_loc1_ && Boolean(this)))
         {
            super();
            if(_loc1_)
            {
            }
            §§goto(addr41);
         }
         mx_internal::_document = this;
         if(_loc2_)
         {
            this.mxmlContent = [this._ImprovementSlotFreeSkin_Group1_c()];
            if(_loc2_)
            {
            }
            §§goto(addr51);
         }
         addr41:
         this.currentState = "normal";
         if(!(_loc1_ && _loc2_))
         {
            states = [new State({
               "name":"normal",
               "overrides":[]
            }),new State({
               "name":"disabled",
               "overrides":[]
            }),new State({
               "name":"highlight",
               "overrides":[new SetProperty().initializeFromObject({
                  "target":"_ImprovementSlotFreeSkin_BriskImageDynaLib1",
                  "name":"dynaBmpSourceName",
                  "value":"slot_free_highlight"
               })]
            }),new State({
               "name":"highlightOver",
               "overrides":[new SetProperty().initializeFromObject({
                  "target":"_ImprovementSlotFreeSkin_BriskImageDynaLib1",
                  "name":"dynaBmpSourceName",
                  "value":"slot_free_highlight"
               })]
            }),new State({
               "name":"down",
               "overrides":[]
            }),new State({
               "name":"over",
               "overrides":[]
            }),new State({
               "name":"up",
               "overrides":[new SetProperty().initializeFromObject({
                  "target":"_ImprovementSlotFreeSkin_BriskImageDynaLib1",
                  "name":"dynaBmpSourceName",
                  "value":"slot_free"
               })]
            })];
            addr51:
         }
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            super.moduleFactory = param1;
            if(_loc2_ || _loc3_)
            {
               if(this.__moduleFactoryInitialized)
               {
                  if(_loc2_ || Boolean(param1))
                  {
                     return;
                  }
               }
            }
            this.__moduleFactoryInitialized = true;
         }
      }
      
      override public function initialize() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_ || _loc1_)
         {
            super.initialize();
         }
      }
      
      override public function setCurrentState(param1:String, param2:Boolean = true) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         if(_loc3_)
         {
            §§push(currentState == "highlight");
            if(_loc3_ || _loc3_)
            {
               §§push(§§pop());
               if(!(_loc4_ && param2))
               {
                  if(§§pop())
                  {
                     if(_loc3_)
                     {
                     }
                  }
                  §§goto(addr53);
               }
               if(!§§pop())
               {
                  if(_loc3_ || Boolean(this))
                  {
                     §§pop();
                     if(_loc3_)
                     {
                     }
                     §§goto(addr125);
                  }
                  §§goto(addr145);
               }
               addr113:
               §§goto(addr114);
               §§push(§§pop());
            }
            §§pop();
            if(_loc3_)
            {
               §§push(param1);
               if(!_loc4_)
               {
                  §§push("over");
                  if(!(_loc4_ && _loc3_))
                  {
                     §§push(§§pop() == §§pop());
                     if(_loc3_)
                     {
                        §§goto(addr53);
                     }
                     §§goto(addr113);
                  }
               }
               §§goto(addr125);
            }
            §§goto(addr61);
         }
         §§push(currentState == "highlightOver");
         if(!_loc4_)
         {
            §§goto(addr113);
         }
         addr53:
         if(§§pop())
         {
            if(!(_loc4_ && _loc3_))
            {
               addr61:
               §§push("highlightOver");
               if(_loc3_ || Boolean(param1))
               {
                  param1 = §§pop();
                  if(_loc4_ && _loc3_)
                  {
                  }
                  addr145:
                  if(this.hostComponent.highlight)
                  {
                     if(!_loc4_)
                     {
                        addr151:
                        §§push("highlight");
                     }
                  }
               }
               param1 = §§pop();
               if(_loc3_)
               {
               }
               §§goto(addr159);
            }
            §§goto(addr155);
         }
         §§push(currentState == "highlight");
         if(_loc3_ || param2)
         {
            §§push(§§pop());
            if(_loc4_)
            {
            }
            addr114:
            if(§§pop())
            {
               if(_loc3_ || _loc3_)
               {
               }
            }
            §§goto(addr137);
         }
         §§pop();
         if(!_loc4_)
         {
            addr125:
            §§push(param1 == "up");
            if(_loc3_)
            {
               addr137:
               if(§§pop())
               {
                  if(_loc3_ || Boolean(param1))
                  {
                     §§goto(addr145);
                  }
                  §§goto(addr151);
               }
               §§goto(addr155);
            }
            §§goto(addr145);
         }
         addr155:
         super.setCurrentState(param1,param2);
         addr159:
      }
      
      private function _ImprovementSlotFreeSkin_Group1_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(!_loc2_)
         {
            _loc1_.width = 138;
            if(!(_loc2_ && Boolean(_loc1_)))
            {
               _loc1_.height = 138;
               if(!_loc2_)
               {
                  _loc1_.mxmlContent = [this._ImprovementSlotFreeSkin_BriskImageDynaLib1_i()];
                  if(_loc2_ && _loc2_)
                  {
                  }
               }
               if(!_loc1_.document)
               {
                  if(_loc3_)
                  {
                  }
               }
            }
            _loc1_.document = this;
         }
         return _loc1_;
      }
      
      private function _ImprovementSlotFreeSkin_BriskImageDynaLib1_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_ || _loc2_)
         {
            _loc1_.dynaLibName = "gui_popups_improvements";
            if(!(_loc3_ && Boolean(this)))
            {
               _loc1_.dynaBmpSourceName = "slot_free";
               if(_loc2_)
               {
                  _loc1_.id = "_ImprovementSlotFreeSkin_BriskImageDynaLib1";
                  if(_loc2_)
                  {
                     if(!_loc1_.document)
                     {
                        if(_loc3_ && _loc2_)
                        {
                        }
                     }
                  }
               }
               _loc1_.document = this;
               if(_loc3_ && _loc3_)
               {
               }
            }
            §§goto(addr88);
         }
         this._ImprovementSlotFreeSkin_BriskImageDynaLib1 = _loc1_;
         if(_loc2_ || Boolean(_loc1_))
         {
            §§goto(addr88);
         }
         addr88:
         BindingManager.executeBindings(this,"_ImprovementSlotFreeSkin_BriskImageDynaLib1",this._ImprovementSlotFreeSkin_BriskImageDynaLib1);
         return _loc1_;
      }
      
      [Bindable(event="propertyChange")]
      public function get _ImprovementSlotFreeSkin_BriskImageDynaLib1() : BriskImageDynaLib
      {
         return this._1333604737_ImprovementSlotFreeSkin_BriskImageDynaLib1;
      }
      
      public function set _ImprovementSlotFreeSkin_BriskImageDynaLib1(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1333604737_ImprovementSlotFreeSkin_BriskImageDynaLib1;
         if(!_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ && _loc3_)
               {
               }
               addr54:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"_ImprovementSlotFreeSkin_BriskImageDynaLib1",_loc2_,param1));
            }
            §§goto(addr62);
         }
         this._1333604737_ImprovementSlotFreeSkin_BriskImageDynaLib1 = param1;
         if(!_loc4_)
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(!_loc4_)
               {
                  §§goto(addr54);
               }
            }
         }
         addr62:
      }
      
      [Bindable(event="propertyChange")]
      public function get hostComponent() : ImprovementSlotComponent
      {
         return this._213507019hostComponent;
      }
      
      public function set hostComponent(param1:ImprovementSlotComponent) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._213507019hostComponent;
         if(!_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc4_ && Boolean(_loc2_)))
               {
                  this._213507019hostComponent = param1;
                  if(_loc4_)
                  {
                  }
               }
               addr59:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"hostComponent",_loc2_,param1));
            }
            §§goto(addr67);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(_loc3_ || Boolean(param1))
            {
               §§goto(addr59);
            }
         }
         addr67:
      }
   }
}

