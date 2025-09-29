package net.bigpoint.cityrama.model.menu
{
   import flash.geom.Point;
   import flash.utils.Dictionary;
   import net.bigpoint.cityrama.constants.ServerOutputConstants;
   import net.bigpoint.cityrama.constants.ServerResConst;
   import org.puremvc.as3.patterns.proxy.Proxy;
   
   public class MainMenuPositionProxy extends Proxy
   {
      public static const NAME:String = "MainMenuPositionProxy";
      
      var _loc1_:Boolean = true;
      var _loc2_:Boolean = false;
      if(_loc1_)
      {
         NAME = "MainMenuPositionProxy";
      }
      
      private var _energyIcon:Point;
      
      private var _realCurrencyIcon:Point;
      
      private var _virtualCurrencyIcon:Point;
      
      private var _populationIcon:Point;
      
      private var _xpIcon:Point;
      
      private var _happynessIcon:Point;
      
      private var _mainmenueInventory:Point;
      
      private var buttonDict:Dictionary;
      
      public function MainMenuPositionProxy(param1:String = null, param2:Object = null)
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         if(!(_loc4_ && Boolean(this)))
         {
            super(param1,param2);
         }
      }
      
      override public function onRegister() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_)
         {
            super.onRegister();
            if(_loc1_)
            {
               this._energyIcon = new Point(0,0);
               if(!(_loc2_ && _loc2_))
               {
                  this._realCurrencyIcon = new Point(0,0);
                  if(_loc1_)
                  {
                  }
               }
               addr118:
               this.buttonDict[ServerResConst.RESOURCE_REALCURRENCY] = this.getrealCurrencyIcon;
               if(!(_loc2_ && Boolean(this)))
               {
                  this.buttonDict[ServerResConst.RESOURCE_VIRTUALCURRENCY] = this.getvirtualCurrencyIcon;
                  if(_loc2_ && Boolean(this))
                  {
                  }
                  addr190:
                  this.buttonDict[ServerResConst.RESOURCE_EXPERIENCE] = this.getxpIcon;
                  if(_loc1_ || Boolean(this))
                  {
                     addr204:
                     this.buttonDict[ServerOutputConstants.GOOD] = this.getmainmenueInventory;
                  }
                  §§goto(addr211);
               }
               this.buttonDict[ServerResConst.RESOURCE_POPULATION] = this.getpopulationIcon;
               if(!_loc2_)
               {
                  addr155:
                  this.buttonDict[ServerResConst.RESOURCE_HAPPINESS_POSITIVE] = this.gethappynessIcon;
                  if(_loc1_ || Boolean(this))
                  {
                     this.buttonDict[ServerResConst.RESOURCE_ENERGY_POSITIVE] = this.getenergyIcon;
                     if(_loc2_ && _loc1_)
                     {
                     }
                     addr211:
                     return;
                  }
                  §§goto(addr190);
               }
               §§goto(addr204);
            }
            addr53:
            this._populationIcon = new Point(0,0);
            if(_loc1_ || Boolean(this))
            {
               this._xpIcon = new Point(0,0);
               if(_loc1_)
               {
                  addr74:
                  this._happynessIcon = new Point(0,0);
                  if(_loc1_ || _loc1_)
                  {
                     this._mainmenueInventory = new Point(0,0);
                     if(_loc2_ && _loc2_)
                     {
                     }
                     §§goto(addr155);
                  }
               }
               this.buttonDict = new Dictionary();
               if(_loc1_ || _loc1_)
               {
                  §§goto(addr118);
               }
               §§goto(addr190);
            }
            §§goto(addr118);
         }
         this._virtualCurrencyIcon = new Point(0,0);
         if(_loc1_ || Boolean(this))
         {
            §§goto(addr53);
         }
         §§goto(addr74);
      }
      
      public function getIconPosition(param1:String) : Point
      {
         var _loc4_:Boolean = true;
         var _loc5_:Boolean = false;
         var _loc2_:Point = null;
         if(_loc4_ || Boolean(_loc2_))
         {
            if(this.buttonDict.hasOwnProperty(param1))
            {
               _loc2_ = this.buttonDict[param1]();
            }
            §§goto(addr60);
         }
         _loc2_ = new Point(0,0);
         addr60:
         return _loc2_;
      }
      
      public function getenergyIcon() : Point
      {
         return this._energyIcon;
      }
      
      public function set energyIcon(param1:Point) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && _loc2_))
         {
            this._energyIcon = param1;
         }
      }
      
      public function getrealCurrencyIcon() : Point
      {
         return this._realCurrencyIcon;
      }
      
      public function set realCurrencyIcon(param1:Point) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            this._realCurrencyIcon = param1;
         }
      }
      
      public function getvirtualCurrencyIcon() : Point
      {
         return this._virtualCurrencyIcon;
      }
      
      public function set virtualCurrencyIcon(param1:Point) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            this._virtualCurrencyIcon = param1;
         }
      }
      
      public function getpopulationIcon() : Point
      {
         return this._populationIcon;
      }
      
      public function set populationIcon(param1:Point) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && _loc3_))
         {
            this._populationIcon = param1;
         }
      }
      
      public function getxpIcon() : Point
      {
         return this._xpIcon;
      }
      
      public function set xpIcon(param1:Point) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            this._xpIcon = param1;
         }
      }
      
      public function gethappynessIcon() : Point
      {
         return this._happynessIcon;
      }
      
      public function set happynessIcon(param1:Point) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            this._happynessIcon = param1;
         }
      }
      
      public function getmainmenueInventory() : Point
      {
         return this._mainmenueInventory;
      }
      
      public function set mainmenueInventory(param1:Point) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            this._mainmenueInventory = param1;
         }
      }
   }
}

