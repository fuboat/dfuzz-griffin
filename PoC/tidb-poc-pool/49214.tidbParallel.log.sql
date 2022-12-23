WITH 
jennifer_0 AS (select  
    ref_0.student_id2 as c0, 
    ref_0.student_id as c1, 
    ref_0.student_id as c2, 
    subq_0.c0 as c3, 
    SPACE
-- 514820752
(
      (select student_id4 from students3)
        ) as c4, 
    ref_0.student_id3 as c5, 
    subq_0.c0 as c6, 
    (select ttt from students3)
       as c7, 
    ref_0.student_id2 as c8, 
    subq_0.c3 as c9, 
    ref_0.student_id3 as c10, 
    ref_0.student_id2 as c11, 
    subq_0.c1 as c12, 
    subq_0.c4 as c13, 
    ref_0.student_id3 as c14, 
    ref_0.student_id as c15
  from 
    students as ref_0
      inner join (select  
            ref_4.student_id2 as c0, 
            77 as c1, 
            ref_3.student_id3 as c2, 
            ref_3.student_id2 as c3, 
            ref_3.student_id as c4
          from 
            students3 as ref_1
                left join students3 as ref_2
                  inner join students as ref_3
                  on ((1<>1))
                on ((1<>1))
              right join students as ref_4
              on (ref_2.xxxxxxxx &
-- 317097467
 ref_2.xxxxxxxx)
          where ref_2.student_id4 is NULL) as subq_0
      on (ref_0.student_id2 = subq_0.c0 )
  where subq_0.c1 LIKE
-- 561717988
 JSON_PRETTY
-- 1915664225
(
      null)), 

jennifer_1 AS (select  
    ref_5.student_id as c0, 
    ref_6.xxxxxxxx as c1, 
    ref_5.student_id2 as c2, 
    ref_6.xxxxxxxx as c3, 
    ref_5.student_id as c4, 
    nullif(case when ref_5.student_id <>
-- 1069755936
 56 then ref_5.student_id else ref_5.student_id end
        ,
      ref_5.student_id) as c5, 
    case when ref_6.xxxxxxxx *
-- 350322227
 (select xxxxxxxx from students3)
           then ref_5.student_id2 else ref_5.student_id2 end
       as c6
  from 
    students as ref_5
      right join students3 as ref_6
      on ((ref_6.xxxxxxxx ||
-- 1738110294
 ref_6.ttt) 
          or (ref_6.xxxxxxxx >=
-- 1034514500
 ref_6.ttt))
  where (1=1))
select  
    ref_7.c3 as c0, 
    case when (ref_7.c3 >
-- 452867621
 null) 
        or ((1=1)) then ref_7.c4 else ref_7.c4 end
       as c1
  from 
    jennifer_1 as ref_7
  where VALUES
-- 332682669
(
      ref_7.c6) LIKE
-- 1812282134
 case when ref_7.c4 <
-- 722308542
 ref_7.c2 then null else null end
      
