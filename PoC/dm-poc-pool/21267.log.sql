WITH 
jennifer_0 AS (select  
    subq_0.c1 as c0
  from 
    (select  
          ref_0.xxxxxxxx as c0, 
          ref_0.xxxxxxxx as c1, 
          ref_0.xxxxxxxx as c2
        from 
          students3 as ref_0
        where ref_0.xxxxxxxx is not NULL) as subq_0
  where (subq_0.c0 is not NULL) 
    and ((1<>1))), 

jennifer_1 AS (select  
    subq_1.c0 as c0, 
    (select xxxxxxxx from students3)
       as c1, 
    27 as c2, 
    (select xxxxxxxx from students3)
       as c3, 
    RTRIM
-- 1845172657
(
      cast(subq_1.c0 as TEXT),
      cast(subq_1.c1 as INT)) as c4, 
    subq_1.c0 as c5, 
    subq_1.c0 as c6
  from 
    (select  
          ref_1.xxxxxxxx as c0, 
          case when (ref_1.xxxxxxxx LIKE
-- 846812080
 ref_1.xxxxxxxx) 
              or (((1=1)) 
                and (EXISTS (
                  select  
                      ref_2.xxxxxxxx as c0, 
                      ref_2.xxxxxxxx as c1, 
                      ref_2.xxxxxxxx as c2, 
                      ref_2.xxxxxxxx as c3, 
                      ref_2.xxxxxxxx as c4, 
                      ref_2.xxxxxxxx as c5, 
                      ref_2.xxxxxxxx as c6
                    from 
                      students3 as ref_2
                    where (select xxxxxxxx from students3)
                         LIKE
-- 1592991384
 (select student_id from students)
                        ))) then 95 else 95 end
             as c1
        from 
          students3 as ref_1
        where 69 <=
-- 1924743259
 9) as subq_1
  where subq_1.c1 <>
-- 1472766461
 case when EXISTS (
        select  
            ref_3.xxxxxxxx as c0, 
            ref_4.student_id3 as c1, 
            subq_1.c1 as c2
          from 
            students3 as ref_3
              inner join students as ref_4
              on (ref_4.student_id <=
-- 1924743259
 ref_4.student_id)
          where ref_4.student_id2 ==
-- 1121754885
 ref_4.student_id) then subq_1.c1 else subq_1.c1 end
      )
select  
    ref_5.c0 as c0, 
    ref_6.c1 as c1, 
    case when subq_2.c1 is not NULL then ref_9.c0 else ref_9.c0 end
       as c2, 
    ref_5.c0 as c3, 
    ref_9.c0 as c4, 
    ref_5.c0 as c5
  from 
    jennifer_0 as ref_5
          inner join jennifer_1 as ref_6
          on (ref_6.c1 LIKE
-- 846812080
 ref_5.c0)
        left join (select  
              ref_7.xxxxxxxx as c0, 
              ref_7.xxxxxxxx as c1
            from 
              students3 as ref_7
            where (select student_id from students)
                 >=
-- 1582488688
 50) as subq_2
        on (EXISTS (
            select  
                ref_8.xxxxxxxx as c0, 
                29 as c1
              from 
                students3 as ref_8
              where ref_6.c2 MOD
-- 1986586432
 ref_6.c2))
      right join jennifer_0 as ref_9
      on (EXISTS (
          select  
              ref_6.c4 as c0, 
              ref_6.c0 as c1, 
              (select xxxxxxxx from students3)
                 as c2, 
              ref_10.student_id3 as c3, 
              subq_2.c1 as c4, 
              ref_9.c0 as c5, 
              ref_10.student_id3 as c6, 
              ref_9.c0 as c7, 
              ref_5.c0 as c8
            from 
              students as ref_10
            where EXISTS (
              select  
                  ref_5.c0 as c0, 
                  ref_6.c0 as c1, 
                  ref_6.c1 as c2, 
                  ref_5.c0 as c3, 
                  65 as c4, 
                  ref_11.c5 as c5, 
                  ref_11.c4 as c6, 
                  ref_11.c3 as c7, 
                  ref_10.student_id2 as c8, 
                  ref_11.c0 as c9, 
                  ref_11.c6 as c10
                from 
                  jennifer_1 as ref_11
                where (subq_2.c0 LIKE
-- 846812080
 ref_5.c0) 
                  and ((1<>1)))))
  where (1<>1)
