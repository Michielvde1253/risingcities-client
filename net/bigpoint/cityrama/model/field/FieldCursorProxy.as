package net.bigpoint.cityrama.model.field
{
   import flash.events.Event;
   import flash.events.TimerEvent;
   import flash.ui.Mouse;
   import flash.utils.Timer;
   import net.bigpoint.cityrama.constants.ApplicationNotificationConstants;
   import net.bigpoint.util.RisingCursor;
   import org.puremvc.as3.patterns.proxy.Proxy;
   
   public class FieldCursorProxy extends Proxy
   {
      public static const NAME:String = "FieldCursorProxy";
      
      public static const CURSOR_RESET:String = "refresh";
      
      public static const CURSOR_NORMAL:String = "cursor_normal";
      
      public static const CURSOR_DEMOLISH:String = "cursor_demolish";
      
      public static const CURSOR_ATTACHED_ITEM:String = "cursor_improvement_small";
      
      var _loc1_:Boolean = false;
      var _loc2_:Boolean = true;
      if(!(_loc1_ && _loc2_))
      {
         NAME = "FieldCursorProxy";
         if(_loc2_)
         {
            CURSOR_RESET = "refresh";
            if(!_loc1_)
            {
               CURSOR_NORMAL = "cursor_normal";
               if(_loc1_ && _loc2_)
               {
               }
               §§goto(addr85);
            }
         }
         addr80:
         CURSOR_ATTACHED_ITEM = "cursor_improvement_small";
         if(_loc1_)
         {
         }
         §§goto(addr85);
      }
      
      public static const CURSOR_MOVE:String = "cursor_move";
      
      if(!_loc1_)
      {
         CURSOR_DEMOLISH = "cursor_demolish";
         if(_loc2_ || FieldCursorProxy)
         {
         }
         §§goto(addr85);
      }
      
      public static const CURSOR_IMPROVEMENT:String = "cursor_improvement";
      
      if(_loc2_ || _loc2_)
      {
         §§goto(addr80);
      }
      addr85:
      
      private static var LIBNAME:String = "gui_infield_gui_mainmenue";
      
      private var _currentCursor:String;
      
      private var watchDog:Timer;
      
      private var _risingCursors:Vector.<RisingCursor>;
      
      private var _loaded:Boolean;
      
      public function FieldCursorProxy(param1:String = null, param2:Object = null)
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         if(!_loc3_)
         {
            super(param1,param2);
         }
      }
      
      override public function onRegister() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!_loc2_)
         {
            this._risingCursors = new Vector.<RisingCursor>();
            if(_loc1_ || Boolean(this))
            {
               this._loaded = false;
               if(_loc1_)
               {
               }
               this._risingCursors.push(new RisingCursor(LIBNAME,LIBNAME,CURSOR_DEMOLISH,CURSOR_DEMOLISH));
               §§goto(addr55);
            }
            this._risingCursors.push(new RisingCursor(LIBNAME,LIBNAME,CURSOR_NORMAL,CURSOR_NORMAL));
            if(!_loc2_)
            {
               this._risingCursors.push(new RisingCursor(LIBNAME,LIBNAME,CURSOR_MOVE,CURSOR_MOVE));
               if(_loc1_)
               {
               }
               §§goto(addr55);
            }
            §§goto(addr115);
         }
         this._risingCursors.push(new RisingCursor(LIBNAME,LIBNAME,CURSOR_ATTACHED_ITEM,CURSOR_ATTACHED_ITEM));
         if(!(_loc2_ && _loc1_))
         {
            this.watchDog = new Timer(1000,0);
            if(_loc1_)
            {
               addr115:
               this.watchDog.addEventListener(TimerEvent.TIMER,this.onCheckRegisteredComplete);
               if(!(_loc2_ && _loc2_))
               {
                  §§goto(addr129);
               }
               §§goto(addr55);
            }
            addr55:
            if(_loc1_)
            {
               this._risingCursors.push(new RisingCursor(LIBNAME,LIBNAME,CURSOR_IMPROVEMENT,CURSOR_IMPROVEMENT));
               if(_loc2_)
               {
               }
               addr129:
               this.watchDog.start();
            }
            return;
         }
         §§goto(addr129);
      }
      
      public function invokeCursor(param1:String) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            if(!this._loaded)
            {
               if(_loc2_)
               {
                  return;
               }
               addr41:
               Mouse.cursor = param1;
               if(!_loc3_)
               {
                  addr46:
                  this._currentCursor = param1;
               }
            }
            §§goto(addr49);
         }
         if(this._currentCursor != param1)
         {
            if(!(_loc3_ && Boolean(this)))
            {
               §§goto(addr41);
            }
            §§goto(addr46);
         }
         addr49:
      }
      
      public function resetCursor() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_)
         {
            Mouse.cursor = CURSOR_NORMAL;
            if(!(_loc2_ && _loc2_))
            {
               this._currentCursor = CURSOR_NORMAL;
            }
         }
      }
      
      override public function onRemove() : void
      {
      }
      
      public function get currentCursor() : String
      {
         return this._currentCursor;
      }
      
      public function set currentCursor(param1:String) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && Boolean(param1)))
         {
            this._currentCursor = param1;
         }
      }
      
      public function onCheckRegisteredComplete(param1:Event) : void
      {
         var _loc6_:Boolean = false;
         var _loc7_:Boolean = true;
         var _loc3_:RisingCursor = null;
         var _loc2_:* = true;
         for each(_loc3_ in this._risingCursors)
         {
            if(!(_loc6_ && Boolean(param1)))
            {
               §§push(_loc3_.isRegistered);
               if(_loc7_ || Boolean(this))
               {
                  if(§§pop())
                  {
                     continue;
                  }
                  if(_loc7_ || Boolean(_loc3_))
                  {
                     §§push(false);
                  }
               }
               _loc2_ = §§pop();
            }
         }
         if(_loc7_)
         {
            if(_loc2_)
            {
               if(!_loc6_)
               {
                  this._loaded = true;
                  if(!(_loc6_ && Boolean(this)))
                  {
                     this.watchDog.stop();
                     if(_loc7_)
                     {
                        this.watchDog.removeEventListener(TimerEvent.TIMER,this.onCheckRegisteredComplete);
                        if(_loc7_ || Boolean(param1))
                        {
                           this.watchDog = null;
                           if(_loc6_)
                           {
                           }
                        }
                     }
                  }
               }
               sendNotification(ApplicationNotificationConstants.APPLICATION_CURSOR_INIT);
            }
         }
      }
   }
}

