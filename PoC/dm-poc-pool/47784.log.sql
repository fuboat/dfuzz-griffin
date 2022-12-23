WITH 
jennifer_0 AS (select  
    subq_1.c2 as c0, 
    subq_0.c0 as c1
  from 
    (select  
            ref_0.xxxxxxxx as c0
          from 
            students3 as ref_0
          where ((select student_id from students)
                 ==
-- 1189641421
 (select student_id from students)
                ) 
            and (97 !=
-- 1804289383
 (select student_id from students)
                )) as subq_0
      inner join (select  
            ref_1.student_id3 as c0, 
            ref_1.student_id2 as c1, 
            ref_1.student_id3 as c2, 
            ref_1.student_id2 as c3, 
            ref_1.student_id2 as c4, 
            (select xxxxxxxx from students3)
               as c5, 
            ref_1.student_id2 as c6, 
            ref_1.student_id3 as c7, 
            (select student_id3 from students)
               as c8, 
            40 as c9
          from 
            students as ref_1
          where ref_1.student_id2 ==
-- 1189641421
 ref_1.student_id2) as subq_1
      on (subq_1.c7 <>
-- 1649760492
 subq_1.c9)
  where subq_0.c0 is not NULL), 

jennifer_1 AS (select  
    subq_2.c9 as c0, 
    cast(coalesce(17,
      subq_2.c8) as INT) as c1
  from 
    (select  
          ref_4.xxxxxxxx as c0, 
          60 as c1, 
          ref_4.xxxxxxxx as c2, 
          ref_3.xxxxxxxx as c3, 
          ref_6.student_id3 as c4, 
          ref_2.student_id as c5, 
          (select student_id3 from students)
             as c6, 
          ref_6.student_id2 as c7, 
          ref_2.student_id3 as c8, 
          ref_6.student_id as c9, 
          ref_3.xxxxxxxx as c10
        from 
          students as ref_2
              left join students3 as ref_3
                inner join students3 as ref_4
                on (EXISTS (
                    select  
                        ref_3.xxxxxxxx as c0, 
                        ref_3.xxxxxxxx as c1, 
                        ref_3.xxxxxxxx as c2, 
                        ref_3.xxxxxxxx as c3
                      from 
                        students as ref_5
                      where (1<>1)))
              on ((select xxxxxxxx from students3)
                     LIKE
-- 2044897763
 ref_2.student_id3)
            inner join students as ref_6
            on ((1=1))
        where ((ref_2.student_id MOD
-- 1365180540
 ref_2.student_id2) 
            and (ref_6.student_id is not NULL)) 
          and ((1<>1))) as subq_2
  where (subq_2.c6 !=
-- 1804289383
 subq_2.c4) 
    and (subq_2.c6 MOD
-- 1365180540
 subq_2.c7)), 

jennifer_2 AS (select  
    case when subq_3.c3 LIKE
-- 783368690
 (select student_id from students)
           then (select student_id from students)
         else (select student_id from students)
         end
       as c0, 
    subq_3.c5 as c1
  from 
    (select  
          ref_7.student_id3 as c0, 
          ref_7.student_id2 as c1, 
          ref_7.student_id2 as c2, 
          100 as c3, 
          case when (EXISTS (
                select  
                    ref_7.student_id3 as c0, 
                    ref_7.student_id as c1, 
                    ref_7.student_id2 as c2, 
                    ref_7.student_id3 as c3, 
                    ref_8.xxxxxxxx as c4, 
                    (select student_id from students)
                       as c5, 
                    ref_8.xxxxxxxx as c6, 
                    ref_7.student_id2 as c7, 
                    ref_8.xxxxxxxx as c8
                  from 
                    students3 as ref_8
                  where ref_8.xxxxxxxx LIKE
-- 2044897763
 ref_7.student_id3)) 
              or ((select xxxxxxxx from students3)
                   LIKE
-- 2044897763
 53) then ref_7.student_id2 else ref_7.student_id2 end
             as c4, 
          ref_7.student_id2 as c5, 
          ref_7.student_id3 as c6, 
          ref_7.student_id3 as c7, 
          DAY
-- 1376710097
(
            cast(ref_7.student_id2 as INT)) as c8
        from 
          students as ref_7
        where ref_7.student_id2 <=
-- 719885386
 ref_7.student_id3) as subq_3
  where subq_3.c4 <=
-- 719885386
 subq_3.c2), 

jennifer_3 AS (select  
    subq_4.c0 as c0, 
    subq_4.c2 as c1
  from 
    (select  
          ref_9.student_id as c0, 
          ref_9.student_id as c1, 
          ref_9.student_id as c2
        from 
          students as ref_9
        where cast(null as TEXT) LIKE
-- 2044897763
 ref_9.student_id2) as subq_4
  where ((1=1)) 
    or (subq_4.c2 is NULL)), 

jennifer_4 AS (select  
    ref_10.xxxxxxxx as c0, 
    ref_10.xxxxxxxx as c1, 
    case when (select student_id from students)
           <
-- 424238335
 LTRIM
-- 1238433452
(
          cast(case when ref_10.xxxxxxxx is NULL then (select student_id from students)
               else (select student_id from students)
               end
             as INT)) then ref_10.xxxxxxxx else ref_10.xxxxxxxx end
       as c2, 
    ref_10.xxxxxxxx as c3, 
    ref_10.xxxxxxxx as c4, 
    case when (select student_id from students)
           LIKE
-- 783368690
 84 then ref_10.xxxxxxxx else ref_10.xxxxxxxx end
       as c5, 
    ref_10.xxxxxxxx as c6, 
    ref_10.xxxxxxxx as c7, 
    ref_10.xxxxxxxx as c8, 
    ref_10.xxxxxxxx as c9, 
    ref_10.xxxxxxxx as c10, 
    (select student_id2 from students)
       as c11, 
    ref_10.xxxxxxxx as c12, 
    ref_10.xxxxxxxx as c13
  from 
    students3 as ref_10
  where 4 is NULL)
select  
    ref_19.c1 as c0, 
    ref_20.c1 as c1, 
    ref_18.student_id2 as c2, 
    ref_20.c0 as c3, 
    ref_16.student_id3 as c4, 
    subq_5.c0 as c5, 
    ref_18.student_id as c6, 
    ref_16.student_id as c7
  from 
    jennifer_0 as ref_11
      inner join (select  
              5 as c0, 
              ref_12.xxxxxxxx as c1, 
              (select xxxxxxxx from students3)
                 as c2
            from 
              students3 as ref_12
                right join jennifer_3 as ref_13
                on (ref_13.c0 =
-- 596516649
 ref_13.c1)
            where ref_13.c0 >=
-- 1350490027
 ref_13.c0) as subq_5
        left join students3 as ref_14
          right join jennifer_3 as ref_15
              inner join students as ref_16
              on ((select student_id from students)
                     <
-- 424238335
 ref_16.student_id)
            inner join students as ref_17
                  inner join students as ref_18
                  on (ref_17.student_id3 is not NULL)
                inner join jennifer_1 as ref_19
                on (ref_17.student_id <
-- 424238335
 ref_18.student_id2)
              inner join jennifer_2 as ref_20
              on (cast(null as TEXT) LIKE
-- 1967513926
 cast(null as TEXT))
            on (ref_19.c0 >=
-- 1350490027
 ref_19.c1)
          on (ref_17.student_id2 >=
-- 1350490027
 ref_17.student_id3)
        on ((ref_19.c0 >
-- 1025202362
 ref_15.c0) 
            or (EXISTS (
              select  
                  ref_21.c1 as c0
                from 
                  jennifer_2 as ref_21
                where (ref_19.c0 is NULL) 
                  and (ref_17.student_id3 >=
-- 1350490027
 ref_17.student_id3))))
      on (ref_19.c0 is NULL)
  where ref_18.student_id LIKE
-- 1102520059
 (select xxxxxxxx from students3)
      
