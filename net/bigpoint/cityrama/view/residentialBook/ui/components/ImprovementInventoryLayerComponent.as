package net.bigpoint.cityrama.view.residentialBook.ui.components
{
   import flash.events.Event;
   import mx.binding.BindingManager;
   import mx.collections.IList;
   import mx.core.ClassFactory;
   import mx.core.IFlexModuleFactory;
   import mx.events.FlexEvent;
   import mx.events.PropertyChangeEvent;
   import net.bigpoint.cityrama.view.common.components.StandardInventoryList;
   import net.bigpoint.cityrama.view.homeImprovement.hipinventory.ui.components.ImprovementInventoryItemRenderer;
   import net.bigpoint.cityrama.view.homeImprovement.hipinventory.ui.components.events.ImprovementInventoryItemRendererEvent;
   import net.bigpoint.cityrama.view.residentialBook.ui.skins.ImprovementInventoryLayerSkin;
   import net.bigpoint.util.RandomUtilities;
   import spark.components.Group;
   import spark.events.IndexChangeEvent;
   
   public class ImprovementInventoryLayerComponent extends Group
   {
      public static const DESELECT_ALL:String = "DESELECT_ALL";
      
      public static const ITEM_SELECTED:String = "ITEM_SELECTED";
      
      var _loc1_:Boolean = false;
      var _loc2_:Boolean = true;
      if(!(_loc1_ && _loc1_))
      {
         DESELECT_ALL = "DESELECT_ALL";
         if(_loc2_)
         {
            ITEM_SELECTED = "ITEM_SELECTED";
         }
      }
      
      private var _1808398663improvementItemList:StandardInventoryList;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      private var _data:IList;
      
      private var _isDirty:Boolean;
      
      public function ImprovementInventoryLayerComponent()
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_ || _loc1_)
         {
            super();
            if(!_loc2_)
            {
               mx_internal::_document = this;
               if(_loc1_)
               {
                  this.percentWidth = 100;
                  if(!_loc2_)
                  {
                     this.percentHeight = 100;
                     if(_loc2_)
                     {
                     }
                  }
               }
               addr69:
               this.addEventListener("creationComplete",this.___ImprovementInventoryLayerComponent_Group1_creationComplete);
            }
            §§goto(addr74);
         }
         this.mxmlContent = [this._ImprovementInventoryLayerComponent_StandardInventoryList1_i()];
         if(_loc1_ || Boolean(this))
         {
            §§goto(addr69);
         }
         addr74:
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
                  if(_loc2_ || Boolean(this))
                  {
                     return;
                  }
               }
               else
               {
                  this.__moduleFactoryInitialized = true;
               }
            }
         }
      }
      
      override public function initialize() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!_loc2_)
         {
            super.initialize();
         }
      }
      
      private function handleCreationComplete() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_ || _loc1_)
         {
            §§push(this.improvementItemList);
            if(_loc1_ || _loc1_)
            {
               §§pop().addEventListener(IndexChangeEvent.CHANGE,this.handleInventoryIndexChanged);
               if(_loc1_)
               {
               }
               §§goto(addr50);
            }
            §§goto(addr45);
         }
         addr45:
         §§pop().addEventListener(ImprovementInventoryItemRendererEvent.SELECTION_CHANGED,this.handleItemSelected);
         addr50:
         this.improvementItemList;
      }
      
      private function handleItemSelected(param1:ImprovementInventoryItemRendererEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            dispatchEvent(new Event(ITEM_SELECTED,true));
         }
      }
      
      private function handleInventoryIndexChanged(param1:IndexChangeEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || _loc2_)
         {
            if(param1.newIndex == -1)
            {
               if(_loc3_ || Boolean(this))
               {
                  dispatchEvent(new Event(DESELECT_ALL,true));
               }
            }
         }
      }
      
      override protected function commitProperties() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!(_loc2_ && _loc1_))
         {
            super.commitProperties();
            if(_loc1_ || Boolean(this))
            {
               §§push(Boolean(this._data));
               if(!_loc2_)
               {
                  if(§§pop())
                  {
                     if(_loc2_)
                     {
                     }
                  }
                  §§goto(addr60);
               }
               §§pop();
               if(!_loc2_)
               {
                  §§push(this._isDirty);
                  if(!_loc2_)
                  {
                     §§push(§§pop());
                  }
                  §§goto(addr60);
               }
            }
            §§goto(addr73);
         }
         this._isDirty = false;
         if(_loc1_)
         {
            addr73:
            this.improvementItemList.dataProvider = this._data;
            §§goto(addr60);
         }
         addr60:
         if(§§pop())
         {
            if(_loc2_ && _loc2_)
            {
            }
         }
      }
      
      public function set data(param1:IList) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            if(!RandomUtilities.isEqual(param1,this._data))
            {
               if(!_loc3_)
               {
                  this._data = param1;
                  if(_loc3_ && Boolean(param1))
                  {
                  }
                  addr50:
                  invalidateProperties();
               }
            }
            §§goto(addr52);
         }
         this._isDirty = true;
         if(!(_loc3_ && Boolean(param1)))
         {
            §§goto(addr50);
         }
         addr52:
      }
      
      private function _ImprovementInventoryLayerComponent_StandardInventoryList1_i() : StandardInventoryList
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:StandardInventoryList = new StandardInventoryList();
         if(!_loc2_)
         {
            _loc1_.itemRenderer = this._ImprovementInventoryLayerComponent_ClassFactory1_c();
            if(!_loc2_)
            {
               _loc1_.percentWidth = 100;
               if(_loc3_)
               {
                  _loc1_.percentHeight = 100;
                  if(_loc3_)
                  {
                     _loc1_.setStyle("skinClass",ImprovementInventoryLayerSkin);
                     if(_loc3_)
                     {
                        _loc1_.id = "improvementItemList";
                        if(_loc3_)
                        {
                           if(!_loc1_.document)
                           {
                              if(_loc2_ && _loc2_)
                              {
                              }
                           }
                        }
                     }
                  }
                  addr81:
                  this.improvementItemList = _loc1_;
                  if(_loc3_ || _loc3_)
                  {
                     addr91:
                     BindingManager.executeBindings(this,"improvementItemList",this.improvementItemList);
                  }
               }
            }
            return _loc1_;
         }
         _loc1_.document = this;
         if(_loc3_ || _loc2_)
         {
            §§goto(addr81);
         }
         §§goto(addr91);
      }
      
      private function _ImprovementInventoryLayerComponent_ClassFactory1_c() : ClassFactory
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:ClassFactory = new ClassFactory();
         if(_loc3_ || _loc2_)
         {
            _loc1_.generator = ImprovementInventoryItemRenderer;
         }
         return _loc1_;
      }
      
      public function ___ImprovementInventoryLayerComponent_Group1_creationComplete(param1:FlexEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            this.handleCreationComplete();
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get improvementItemList() : StandardInventoryList
      {
         return this._1808398663improvementItemList;
      }
      
      public function set improvementItemList(param1:StandardInventoryList) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1808398663improvementItemList;
         if(!(_loc4_ && Boolean(this)))
         {
            if(_loc2_ !== param1)
            {
               if(!_loc4_)
               {
                  this._1808398663improvementItemList = param1;
                  if(_loc3_)
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc4_ && Boolean(_loc2_))
                        {
                        }
                     }
                  }
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"improvementItemList",_loc2_,param1));
               }
            }
         }
      }
   }
}

