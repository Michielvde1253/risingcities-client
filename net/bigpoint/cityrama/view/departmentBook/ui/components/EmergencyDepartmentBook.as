package net.bigpoint.cityrama.view.departmentBook.ui.components
{
   import mx.collections.ArrayCollection;
   import mx.core.IFlexModuleFactory;
   import net.bigpoint.cityrama.view.common.components.PaperPopupWindow;
   import net.bigpoint.util.RandomUtilities;
   
   public class EmergencyDepartmentBook extends PaperPopupWindow
   {
      var _loc1_:Boolean = false;
      var _loc2_:Boolean = true;
      if(_loc2_ || _loc2_)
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
      
      private var _sideMenuComponent:SideMenuDepartmentBook;
      
      private var _departmentBookTabData:ArrayCollection;
      
      private var _tabsDirty:Boolean;
      
      public function EmergencyDepartmentBook()
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!_loc1_)
         {
            super();
            if(_loc1_ && _loc2_)
            {
            }
            §§goto(addr63);
         }
         mx_internal::_document = this;
         if(!(_loc1_ && Boolean(this)))
         {
            this.styleName = "emergencyDepartmentBook";
            if(!_loc1_)
            {
               this.showBackButton = false;
               if(_loc2_)
               {
                  addr63:
                  this.width = 775;
                  if(!(_loc1_ && _loc1_))
                  {
                     addr73:
                     this.height = 440;
                  }
                  return;
               }
            }
         }
         §§goto(addr73);
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || Boolean(param1))
         {
            super.moduleFactory = param1;
            if(_loc2_ && _loc3_)
            {
            }
            §§goto(addr55);
         }
         if(this.__moduleFactoryInitialized)
         {
            if(!(_loc2_ && _loc3_))
            {
               addr55:
               return;
            }
         }
         this.__moduleFactoryInitialized = true;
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
      
      override protected function commitProperties() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_)
         {
            super.commitProperties();
            if(!_loc2_)
            {
               §§push(Boolean(this._departmentBookTabData));
               if(_loc1_)
               {
                  if(§§pop())
                  {
                     if(_loc1_)
                     {
                        §§pop();
                        if(_loc1_)
                        {
                        }
                        addr58:
                        this._tabsDirty = false;
                        if(!(_loc2_ && Boolean(this)))
                        {
                           tabData = this._departmentBookTabData;
                        }
                     }
                  }
               }
               addr55:
               if(§§pop())
               {
                  if(_loc1_)
                  {
                     §§goto(addr58);
                  }
               }
            }
            §§push(this._tabsDirty);
            if(!(_loc2_ && _loc2_))
            {
               §§push(§§pop());
            }
            §§goto(addr55);
         }
      }
      
      override protected function partAdded(param1:String, param2:Object) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         if(!_loc4_)
         {
            super.partAdded(param1,param2);
            if(_loc3_ || Boolean(param2))
            {
               if(param2 == this.sideMenu)
               {
                  if(!(_loc4_ && _loc3_))
                  {
                     this._sideMenuComponent = new SideMenuDepartmentBook();
                     if(!(_loc4_ && Boolean(param1)))
                     {
                        §§push(this._sideMenuComponent);
                        if(!(_loc4_ && Boolean(param2)))
                        {
                           §§push(100);
                           if(_loc3_ || _loc3_)
                           {
                              §§pop().percentWidth = §§pop();
                              if(_loc4_)
                              {
                              }
                           }
                           addr85:
                           §§pop().percentHeight = §§pop();
                           if(!(_loc4_ && _loc3_))
                           {
                              this.sideMenu.addElement(this._sideMenuComponent);
                           }
                        }
                        addr84:
                        §§goto(addr85);
                        §§push(100);
                     }
                  }
               }
               return;
            }
         }
         §§goto(addr84);
         §§push(this._sideMenuComponent);
      }
      
      public function get sideMenuComponent() : SideMenuDepartmentBook
      {
         return this._sideMenuComponent;
      }
      
      public function set departmentBookTabData(param1:ArrayCollection) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            if(!RandomUtilities.isEqual(param1,this._departmentBookTabData))
            {
               if(_loc2_ && _loc2_)
               {
               }
               addr41:
               this._tabsDirty = true;
               if(_loc3_ || _loc2_)
               {
                  addr51:
                  invalidateProperties();
               }
            }
            return;
         }
         this._departmentBookTabData = param1;
         if(!_loc2_)
         {
            §§goto(addr41);
         }
         §§goto(addr51);
      }
   }
}

