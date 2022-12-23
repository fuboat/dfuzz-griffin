WITH 
jennifer_0 AS (select  
    IS_IPV6
-- 1270940570
(
      (select xxxxxxxx from students3)
        ) as c0, 
    subq_1.c0 as c1, 
    subq_1.c0 as c2, 
    subq_1.c0 as c3, 
    subq_1.c0 as c4
  from 
    (select  
          (select student_id2 from students)
             as c0
        from 
          (select  
                ref_0.ttt as c0, 
                ref_0.xxxxxxxx as c1, 
                ref_0.ttt as c2
              from 
                students3 as ref_0
                  left join students as ref_1
                  on ((1=1))
              where EXISTS (
                select  
                    ref_2.student_id4 as c0, 
                    ref_0.ttt as c1, 
                    ref_1.student_id2 as c2
                  from 
                    students3 as ref_2
                  where ref_0.ttt >
-- 1665027998
 ref_2.ttt)) as subq_0
        where (subq_0.c0 &
-- 1565893966
 subq_0.c1) 
          or (83 ^
-- 344695980
 subq_0.c0)) as subq_1
  where subq_1.c0 <
-- 997622518
 AES_DECRYPT
-- 218211937
(
      subq_1.c0,
      case when (((select xxxxxxxx from students3)
                 |
-- 1051406228
 null) 
            or ((select ttt from students3)
                 *
-- 1415157478
 null)) 
          and (subq_1.c0 AND
-- 587044853
 null) then null else null end
        )), 

jennifer_1 AS (select  
    ref_4.student_id as c0, 
    subq_2.c1 as c1, 
    ref_4.student_id2 as c2, 
    subq_2.c1 as c3, 
    ref_4.student_id2 as c4, 
    case when (select xxxxxxxx from students3)
           <=
-- 1944209701
 nullif(null,
          LOG2
-- 482310591
(
            null)) then ref_4.student_id2 else ref_4.student_id2 end
       as c5
  from 
    (select  
            ref_3.student_id4 as c0, 
            ref_3.ttt as c1
          from 
            students3 as ref_3
          where (ref_3.ttt |
-- 2060658232
 ref_3.ttt) 
            or (ref_3.ttt |
-- 2071487353
 ref_3.xxxxxxxx)) as subq_2
      left join students as ref_4
      on (ref_4.student_id3 LIKE
-- 634395406
 subq_2.c1)
  where case when ref_4.student_id3 AND
-- 427589847
 44 then subq_2.c0 else subq_2.c0 end
       <
-- 997622518
 case when (VALUES
-- 1380595288
(
            subq_2.c1) <=
-- 498988752
 subq_2.c1) 
        and ((null *
-- 376630526
 null) 
          and ((1<>1))) then subq_2.c1 else subq_2.c1 end
      )
select  
    subq_3.c6 as c0, 
    subq_3.c7 as c1, 
    case when EXISTS (
        select  
            subq_3.c1 as c0, 
            ref_10.xxxxxxxx as c1, 
            subq_3.c2 as c2, 
            (select student_id4 from students3)
               as c3, 
            subq_3.c0 as c4, 
            ref_10.xxxxxxxx as c5, 
            (select student_id from students)
               as c6, 
            23 as c7
          from 
            students3 as ref_10
          where ref_10.xxxxxxxx OR
-- 861362165
 subq_3.c1) then subq_3.c7 else subq_3.c7 end
       as c2, 
    INTERVAL
-- 1926408450
(
      subq_3.c3,
      subq_3.c1) as c3
  from 
    (select  
          ref_6.c3 as c0, 
          ref_8.c3 as c1, 
          ref_8.c3 as c2, 
          ref_5.c1 as c3, 
          (select student_id4 from students3)
             as c4, 
          31 as c5, 
          ref_5.c1 as c6, 
          (select ttt from students3)
             as c7, 
          89 as c8
        from 
          jennifer_1 as ref_5
              inner join jennifer_0 as ref_6
                left join students as ref_7
                  right join jennifer_1 as ref_8
                  on (ref_8.c2 is NULL)
                on ((1=1))
              on (ref_8.c3 OR
-- 1526244275
 (select xxxxxxxx from students3)
                    )
            inner join students3 as ref_9
            on (ref_8.c5 = ref_9.student_id4 )
        where ref_9.xxxxxxxx is NULL) as subq_3
  where subq_3.c2 <>
-- 163203751
 subq_3.c1
