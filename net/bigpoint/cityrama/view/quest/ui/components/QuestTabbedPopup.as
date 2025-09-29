package net.bigpoint.cityrama.view.quest.ui.components
{
   import mx.collections.ArrayCollection;
   import mx.core.IFlexModuleFactory;
   import net.bigpoint.cityrama.view.common.components.PaperPopupWindow;
   import net.bigpoint.util.RandomUtilities;
   
   public class QuestTabbedPopup extends PaperPopupWindow
   {
      var _loc1_:Boolean = true;
      var _loc2_:Boolean = false;
      if(_loc1_ || _loc1_)
      {
         _skinParts = {
            "moveArea":false,
            "closeButton":false,
            "controlBarGroup":false,
            "contentGroup":false,
            "backButton":false,
            "tabBar":false,
            "sideMenu":false,
            "titleDisplay":false
         };
      }
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      private var _questTabData:ArrayCollection;
      
      private var _tabsDirty:Boolean;
      
      public function QuestTabbedPopup()
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!_loc2_)
         {
            super();
            if(!_loc2_)
            {
               mx_internal::_document = this;
               if(_loc1_ || _loc1_)
               {
               }
               §§goto(addr75);
            }
            this.styleName = "tabbedQuest";
            if(!_loc2_)
            {
               this.showBackButton = false;
               if(_loc2_ && _loc1_)
               {
               }
            }
            this.width = 775;
            if(_loc2_ && Boolean(this))
            {
            }
            §§goto(addr75);
         }
         this.height = 440;
         addr75:
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || Boolean(this))
         {
            super.moduleFactory = param1;
            if(_loc2_ || _loc3_)
            {
            }
            §§goto(addr47);
         }
         if(this.__moduleFactoryInitialized)
         {
            if(_loc2_ || _loc2_)
            {
               addr47:
               return;
            }
         }
         this.__moduleFactoryInitialized = true;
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
      
      override protected function commitProperties() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_ || _loc1_)
         {
            super.commitProperties();
            if(!_loc2_)
            {
               §§push(Boolean(this._questTabData));
               if(!_loc2_)
               {
                  §§goto(addr60);
               }
               §§pop();
               if(!_loc2_)
               {
                  §§push(this._tabsDirty);
                  if(_loc1_)
                  {
                     §§goto(addr59);
                  }
                  §§goto(addr60);
               }
            }
         }
         this._tabsDirty = false;
         if(!_loc2_)
         {
            §§goto(addr73);
         }
         addr60:
         if(§§pop())
         {
            if(_loc2_ && _loc2_)
            {
            }
            addr59:
            §§push(§§pop());
         }
         if(§§pop())
         {
            if(_loc2_ && _loc1_)
            {
            }
            addr73:
            tabData = this._questTabData;
         }
      }
      
      public function set questTabData(param1:ArrayCollection) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            if(!RandomUtilities.isEqual(param1,this._questTabData))
            {
               if(!_loc2_)
               {
                  this._questTabData = param1;
                  if(_loc2_ && Boolean(this))
                  {
                  }
               }
               this._tabsDirty = true;
               if(_loc3_)
               {
               }
            }
            §§goto(addr48);
         }
         invalidateProperties();
         addr48:
      }
   }
}

