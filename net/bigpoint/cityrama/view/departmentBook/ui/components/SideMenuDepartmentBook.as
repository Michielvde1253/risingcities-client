package net.bigpoint.cityrama.view.departmentBook.ui.components
{
   import flash.accessibility.*;
   import flash.debugger.*;
   import flash.display.*;
   import flash.errors.*;
   import flash.events.*;
   import flash.external.*;
   import flash.filters.*;
   import flash.geom.*;
   import flash.media.*;
   import flash.net.*;
   import flash.printing.*;
   import flash.profiler.*;
   import flash.system.*;
   import flash.text.*;
   import flash.ui.*;
   import flash.utils.*;
   import flash.xml.*;
   import mx.binding.*;
   import mx.core.ClassFactory;
   import mx.core.IFlexModuleFactory;
   import mx.styles.*;
   import net.bigpoint.cityrama.view.architectBook.ui.skins.SideMenueArchCategorySkin;
   import net.bigpoint.cityrama.view.friendBook.ui.components.SideMenuFriendBookItemRenderer;
   import spark.components.List;
   
   public class SideMenuDepartmentBook extends List
   {
      var _loc1_:Boolean = false;
      var _loc2_:Boolean = true;
      if(_loc2_)
      {
         _skinParts = {
            "dataGroup":false,
            "scroller":false,
            "dropIndicator":false
         };
      }
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      public function SideMenuDepartmentBook()
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_ || _loc1_)
         {
            super();
            if(_loc1_)
            {
            }
            §§goto(addr29);
         }
         this.itemRenderer = this._SideMenuDepartmentBook_ClassFactory1_c();
         addr29:
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var factory:IFlexModuleFactory;
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         factory = param1;
         if(!(_loc3_ && Boolean(this)))
         {
            super.moduleFactory = factory;
            if(!(_loc3_ && Boolean(this)))
            {
               if(this.__moduleFactoryInitialized)
               {
                  if(_loc4_ || Boolean(this))
                  {
                     return;
                  }
               }
               this.__moduleFactoryInitialized = true;
               if(_loc3_ && Boolean(param1))
               {
               }
            }
            §§goto(addr93);
         }
         if(!this.styleDeclaration)
         {
            if(_loc4_)
            {
               this.styleDeclaration = new CSSStyleDeclaration(null,styleManager);
               if(_loc3_)
               {
               }
            }
            §§goto(addr93);
         }
         this.styleDeclaration.defaultFactory = function():void
         {
            this.skinClass = SideMenueArchCategorySkin;
         };
         addr93:
      }
      
      override public function initialize() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!(_loc1_ && _loc1_))
         {
            super.initialize();
         }
      }
      
      private function _SideMenuDepartmentBook_ClassFactory1_c() : ClassFactory
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:ClassFactory = new ClassFactory();
         if(_loc2_ || Boolean(_loc1_))
         {
            _loc1_.generator = SideMenuFriendBookItemRenderer;
         }
         return _loc1_;
      }
   }
}

