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
   
   public class ArchitectNeedItemRenderer extends ItemRenderer implements IStateClient2
   {
      private var _816216256visual:BriskImageDynaLib;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      private var _data:BlueprintImageVO;
      
      private var _dataIsDirty:Boolean;
      
      public function ArchitectNeedItemRenderer()
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_ || _loc2_)
         {
            super();
            if(_loc1_ || _loc2_)
            {
               mx_internal::_document = this;
               if(!_loc2_)
               {
                  this.autoDrawBackground = false;
                  if(_loc1_)
                  {
                  }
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
               addr98:
               return;
               addr67:
            }
            this.mxmlContent = [this._ArchitectNeedItemRenderer_Group1_c()];
            if(_loc1_)
            {
            }
            §§goto(addr67);
         }
         this.currentState = "normal";
         if(_loc1_ || Boolean(this))
         {
            §§goto(addr67);
         }
         §§goto(addr98);
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || _loc2_)
         {
            super.moduleFactory = param1;
            if(!(_loc2_ && Boolean(this)))
            {
               if(this.__moduleFactoryInitialized)
               {
                  if(_loc3_)
                  {
                  }
               }
            }
            this.__moduleFactoryInitialized = true;
            return;
         }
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
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            super.data = param1;
            if(!(_loc3_ && Boolean(this)))
            {
               if(!RandomUtilities.isEqual(param1,this._data))
               {
                  if(_loc2_ || _loc2_)
                  {
                     this._data = param1 as BlueprintImageVO;
                     if(!_loc3_)
                     {
                        this._dataIsDirty = true;
                        if(_loc3_ && Boolean(param1))
                        {
                        }
                     }
                     invalidateProperties();
                  }
               }
            }
         }
      }
      
      override protected function commitProperties() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_ || _loc1_)
         {
            super.commitProperties();
            if(!_loc2_)
            {
               if(this._dataIsDirty)
               {
                  if(_loc1_)
                  {
                  }
               }
               §§goto(addr102);
            }
            addr39:
            §§push(this.visual);
            if(_loc1_ || _loc1_)
            {
               §§push(this._data);
               if(_loc1_)
               {
                  addr93:
                  §§push(§§pop().visualLibName);
                  if(!_loc2_)
                  {
                     §§pop().dynaLibName = §§pop();
                     if(_loc1_ || _loc1_)
                     {
                        §§push(this.visual);
                        if(_loc1_)
                        {
                        }
                        addr101:
                        §§pop().toolTip = this._data.toolTip;
                        §§goto(addr98);
                     }
                     addr96:
                     addr98:
                     addr102:
                     return;
                     §§push(this.visual);
                  }
                  §§pop().dynaBmpSourceName = §§pop();
                  if(!_loc2_)
                  {
                     §§goto(addr96);
                  }
                  §§goto(addr102);
               }
               addr90:
               §§push(§§pop().visualName);
               if(_loc1_)
               {
                  §§goto(addr93);
               }
               §§goto(addr101);
            }
            §§push(this._data);
            if(_loc1_ || _loc1_)
            {
               §§goto(addr90);
            }
            §§goto(addr101);
         }
         this._dataIsDirty = false;
         if(_loc1_ || _loc2_)
         {
            §§goto(addr39);
         }
         §§goto(addr102);
      }
      
      private function _ArchitectNeedItemRenderer_Group1_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(!_loc2_)
         {
            _loc1_.width = 50;
            if(_loc2_ && _loc3_)
            {
            }
            §§goto(addr79);
         }
         _loc1_.height = 40;
         if(!(_loc2_ && _loc3_))
         {
            _loc1_.mxmlContent = [this._ArchitectNeedItemRenderer_BriskImageDynaLib1_i()];
            if(_loc3_ || _loc2_)
            {
               if(!_loc1_.document)
               {
                  if(_loc2_ && _loc2_)
                  {
                  }
               }
            }
            _loc1_.document = this;
         }
         addr79:
         return _loc1_;
      }
      
      private function _ArchitectNeedItemRenderer_BriskImageDynaLib1_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_)
         {
            _loc1_.bottom = 0;
            if(_loc2_ || _loc3_)
            {
               _loc1_.horizontalCenter = 0;
               if(_loc3_ && _loc3_)
               {
               }
               §§goto(addr84);
            }
            _loc1_.id = "visual";
            if(_loc3_)
            {
            }
            §§goto(addr78);
         }
         if(!_loc1_.document)
         {
            if(_loc2_)
            {
               _loc1_.document = this;
               if(_loc3_ && Boolean(_loc1_))
               {
               }
               §§goto(addr78);
            }
         }
         this.visual = _loc1_;
         if(!_loc3_)
         {
            addr78:
            BindingManager.executeBindings(this,"visual",this.visual);
            §§goto(addr84);
         }
         addr84:
         return _loc1_;
      }
      
      [Bindable(event="propertyChange")]
      public function get visual() : BriskImageDynaLib
      {
         return this._816216256visual;
      }
      
      public function set visual(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._816216256visual;
         if(!(_loc4_ && _loc3_))
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc4_ && _loc3_))
               {
                  this._816216256visual = param1;
                  if(_loc4_)
                  {
                  }
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc3_ || Boolean(_loc2_))
                  {
                  }
               }
            }
            §§goto(addr72);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"visual",_loc2_,param1));
         addr72:
      }
   }
}

