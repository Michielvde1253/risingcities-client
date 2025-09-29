package org.puremvc.as3.core
{
   import org.puremvc.as3.interfaces.IModel;
   import org.puremvc.as3.interfaces.IProxy;
   
   public class Model implements IModel
   {
      protected static var instance:IModel;
      
      protected const SINGLETON_MSG:String = "Model Singleton already constructed!";
      
      protected var proxyMap:Array;
      
      public function Model()
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_)
         {
            super();
            if(_loc2_)
            {
            }
            §§goto(addr55);
         }
         if(instance != null)
         {
            if(!(_loc1_ && _loc2_))
            {
               throw Error(SINGLETON_MSG);
            }
         }
         instance = this;
         if(!_loc1_)
         {
            §§goto(addr55);
         }
         addr55:
         proxyMap = new Array();
         if(_loc2_)
         {
            initializeModel();
         }
      }
      
      public static function getInstance() : IModel
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_)
         {
            §§push(instance);
            if(!(_loc2_ && Model))
            {
               if(§§pop() == null)
               {
                  if(!_loc2_)
                  {
                     instance = new Model();
                  }
               }
            }
            §§goto(addr39);
         }
         addr39:
         instance;
         return §§pop();
      }
      
      protected function initializeModel() : void
      {
      }
      
      public function removeProxy(param1:String) : IProxy
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:IProxy = proxyMap[param1] as IProxy;
         if(_loc3_)
         {
            if(_loc2_)
            {
               if(_loc3_)
               {
                  proxyMap[param1] = null;
                  if(_loc4_ && Boolean(_loc2_))
                  {
                  }
               }
            }
            §§goto(addr46);
         }
         _loc2_.onRemove();
         addr46:
         return _loc2_;
      }
      
      public function hasProxy(param1:String) : Boolean
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         §§push(proxyMap[param1] == null);
         if(_loc2_ || Boolean(param1))
         {
            §§push(!§§pop());
         }
         return §§pop();
      }
      
      public function retrieveProxy(param1:String) : IProxy
      {
         return proxyMap[param1];
      }
      
      public function registerProxy(param1:IProxy) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            proxyMap[param1.getProxyName()] = param1;
            if(_loc3_ && _loc2_)
            {
            }
            §§goto(addr29);
         }
         param1.onRegister();
         addr29:
      }
   }
}

