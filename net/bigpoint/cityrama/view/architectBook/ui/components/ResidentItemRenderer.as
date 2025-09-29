package net.bigpoint.cityrama.view.architectBook.ui.components
{
   import mx.binding.BindingManager;
   import mx.core.IFlexModuleFactory;
   import mx.core.IStateClient2;
   import mx.events.PropertyChangeEvent;
   import mx.states.State;
   import net.bigpoint.cityrama.model.architecturalBook.vo.BlueprintImageVO;
   import net.bigpoint.cityrama.view.common.components.BriskImageDynaLib;
   import net.bigpoint.util.RandomUtilities;
   import spark.components.Group;
   import spark.components.supportClasses.ItemRenderer;
   
   public class ResidentItemRenderer extends ItemRenderer implements IStateClient2
   {
      private var _816216256visual:BriskImageDynaLib;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      private var _data:BlueprintImageVO;
      
      private var _dataIsDirty:Boolean;
      
      public function ResidentItemRenderer()
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_)
         {
            super();
            if(!_loc1_)
            {
               mx_internal::_document = this;
               if(_loc2_ || _loc1_)
               {
               }
               §§goto(addr94);
            }
            states = [new State({
               "name":"normal",
               "overrides":[]
            }),new State({
               "name":"hovered",
               "overrides":[]
            }),new State({
               "name":"selected",
               "overrides":[]
            })];
            addr63:
            §§goto(addr94);
         }
         this.autoDrawBackground = false;
         if(!_loc1_)
         {
            this.mxmlContent = [this._ResidentItemRenderer_Group1_c()];
            if(!(_loc1_ && Boolean(this)))
            {
               this.currentState = "normal";
               if(_loc2_)
               {
               }
            }
            addr94:
            return;
         }
         §§goto(addr63);
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            super.moduleFactory = param1;
            if(!_loc2_)
            {
               if(this.__moduleFactoryInitialized)
               {
                  if(!_loc2_)
                  {
                     return;
                  }
               }
            }
            §§goto(addr39);
         }
         this.__moduleFactoryInitialized = true;
         addr39:
      }
      
      override public function initialize() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_)
         {
            super.initialize();
         }
      }
      
      override public function set data(param1:Object) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            super.data = param1;
            if(_loc3_ || _loc2_)
            {
            }
            §§goto(addr70);
         }
         if(!RandomUtilities.isEqual(param1,this._data))
         {
            if(!_loc2_)
            {
               this._data = param1 as BlueprintImageVO;
               if(_loc3_ || _loc3_)
               {
               }
               §§goto(addr70);
            }
            this._dataIsDirty = true;
            if(_loc3_ || Boolean(this))
            {
               §§goto(addr70);
            }
         }
         addr70:
         invalidateProperties();
      }
      
      override protected function commitProperties() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_)
         {
            super.commitProperties();
            if(!(_loc2_ && Boolean(this)))
            {
               if(this._dataIsDirty)
               {
                  if(!_loc2_)
                  {
                     this._dataIsDirty = false;
                     if(_loc1_ || _loc1_)
                     {
                        §§push(this.visual);
                        if(!(_loc2_ && _loc1_))
                        {
                           §§push(this._data);
                           if(!_loc2_)
                           {
                              §§push(§§pop().visualLibName);
                              if(_loc1_ || _loc2_)
                              {
                                 §§pop().dynaLibName = §§pop();
                                 if(_loc2_)
                                 {
                                 }
                              }
                              addr88:
                              §§pop().dynaBmpSourceName = §§pop();
                              if(_loc1_ || Boolean(this))
                              {
                              }
                           }
                           addr101:
                           §§pop().toolTip = §§pop().toolTip;
                           addr100:
                        }
                        addr98:
                        §§goto(addr100);
                        §§push(this._data);
                     }
                  }
               }
               return;
            }
            §§push(this.visual);
            if(!_loc2_)
            {
               §§push(this._data);
               if(_loc1_)
               {
                  §§push(§§pop().visualName);
                  if(!_loc2_)
                  {
                     §§goto(addr88);
                  }
               }
               §§goto(addr101);
            }
         }
         §§goto(addr98);
         §§push(this.visual);
      }
      
      private function _ResidentItemRenderer_Group1_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(_loc3_)
         {
            _loc1_.width = 40;
            if(_loc3_ || Boolean(this))
            {
               _loc1_.height = 40;
               if(!_loc2_)
               {
                  _loc1_.mxmlContent = [this._ResidentItemRenderer_BriskImageDynaLib1_i()];
                  if(_loc3_)
                  {
                  }
               }
               addr61:
               _loc1_.document = this;
            }
            if(!_loc1_.document)
            {
               if(_loc3_)
               {
                  §§goto(addr61);
               }
            }
         }
         return _loc1_;
      }
      
      private function _ResidentItemRenderer_BriskImageDynaLib1_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_)
         {
            _loc1_.verticalCenter = 0;
            if(_loc3_)
            {
            }
            §§goto(addr53);
         }
         _loc1_.horizontalCenter = 0;
         if(!_loc3_)
         {
            _loc1_.id = "visual";
            if(_loc2_)
            {
               if(!_loc1_.document)
               {
                  if(_loc2_)
                  {
                     §§goto(addr53);
                  }
                  addr53:
                  _loc1_.document = this;
                  if(_loc2_)
                  {
                     addr58:
                     this.visual = _loc1_;
                     if(_loc2_ || Boolean(_loc1_))
                     {
                     }
                     §§goto(addr74);
                  }
                  BindingManager.executeBindings(this,"visual",this.visual);
                  addr74:
                  return _loc1_;
               }
            }
         }
         §§goto(addr58);
      }
      
      [Bindable(event="propertyChange")]
      public function get visual() : BriskImageDynaLib
      {
         return this._816216256visual;
      }
      
      public function set visual(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._816216256visual;
         if(_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
               }
               addr49:
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc4_ || Boolean(_loc2_))
                  {
                     addr60:
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"visual",_loc2_,param1));
                  }
               }
            }
            return;
         }
         this._816216256visual = param1;
         if(_loc4_ || _loc3_)
         {
            §§goto(addr49);
         }
         §§goto(addr60);
      }
   }
}

