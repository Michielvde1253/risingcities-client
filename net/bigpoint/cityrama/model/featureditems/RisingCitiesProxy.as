package net.bigpoint.cityrama.model.featureditems
{
   import net.bigpoint.cityrama.model.field.PlayfieldProxy;
   import net.bigpoint.cityrama.model.game.GameConfigProxy;
   import net.bigpoint.cityrama.model.player.PlayerProxy;
   import net.bigpoint.cityrama.model.preloader.CvTagProxy;
   import org.puremvc.as3.interfaces.IProxy;
   import org.puremvc.as3.patterns.proxy.Proxy;
   
   public class RisingCitiesProxy extends Proxy implements IProxy
   {
      private var _playerProxy:PlayerProxy;
      
      private var _gameConfigProxy:GameConfigProxy;
      
      private var _cvTagProxy:CvTagProxy;
      
      private var _playfieldProxy:PlayfieldProxy;
      
      public function RisingCitiesProxy(param1:String, param2:Object = null)
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         if(!_loc4_)
         {
            super(param1,param2);
         }
      }
      
      protected function reset() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!_loc1_)
         {
            this._playerProxy = null;
            if(_loc2_)
            {
               this._gameConfigProxy = null;
               if(!(_loc1_ && _loc2_))
               {
                  this._cvTagProxy = null;
                  if(_loc2_ || _loc1_)
                  {
                  }
                  §§goto(addr51);
               }
            }
         }
         this._playfieldProxy = null;
         addr51:
      }
      
      protected function get playerProxy() : PlayerProxy
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!_loc1_)
         {
            §§push(this._playerProxy);
            if(!_loc1_)
            {
               if(§§pop() == null)
               {
                  if(_loc1_ && _loc1_)
                  {
                  }
               }
               addr44:
               §§push(this._playerProxy);
            }
            return §§pop();
         }
         this._playerProxy = facade.retrieveProxy(PlayerProxy.NAME) as PlayerProxy;
         §§goto(addr44);
      }
      
      protected function get gameConfigProxy() : GameConfigProxy
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!_loc2_)
         {
            §§push(this._gameConfigProxy);
            if(!(_loc2_ && _loc1_))
            {
               if(§§pop() == null)
               {
                  if(!_loc2_)
                  {
                     this._gameConfigProxy = facade.retrieveProxy(GameConfigProxy.NAME) as GameConfigProxy;
                  }
               }
            }
            §§goto(addr45);
         }
         addr45:
         this._gameConfigProxy;
         return §§pop();
      }
      
      protected function get cvTagProxy() : CvTagProxy
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_)
         {
            §§push(this._cvTagProxy);
            if(!(_loc2_ && _loc2_))
            {
               if(§§pop() == null)
               {
                  if(_loc1_)
                  {
                  }
               }
               addr43:
               §§push(this._cvTagProxy);
            }
            return §§pop();
         }
         this._cvTagProxy = facade.retrieveProxy(CvTagProxy.NAME) as CvTagProxy;
         §§goto(addr43);
      }
      
      protected function get playfieldProxy() : PlayfieldProxy
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_ || _loc2_)
         {
            §§push(this._playfieldProxy);
            if(_loc2_ || _loc2_)
            {
               if(§§pop() == null)
               {
                  if(_loc2_ || _loc1_)
                  {
                     this._playfieldProxy = facade.retrieveProxy(PlayfieldProxy.NAME) as PlayfieldProxy;
                  }
               }
            }
            §§goto(addr63);
         }
         addr63:
         this._playfieldProxy;
         return §§pop();
      }
   }
}

