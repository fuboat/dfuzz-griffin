WITH 
jennifer_0 AS (select  
    ref_0.student_id as c0, 
    ref_0.student_id3 as c1, 
    ref_0.student_id2 as c2, 
    ref_0.student_id as c3, 
    (select student_id2 from students)
       as c4, 
    96 as c5, 
    ref_0.student_id2 as c6, 
    ref_0.student_id as c7, 
    ascii
-- 685710872
(
      null) as c8, 
    ref_0.student_id as c9, 
    ref_0.student_id as c10, 
    ref_0.student_id2 as c11, 
    ref_0.student_id2 as c12, 
    (select student_id2 from students)
       as c13, 
    ref_0.student_id2 as c14, 
    ref_0.student_id2 as c15, 
    ref_0.student_id2 as c16, 
    ref_0.student_id2 as c17, 
    case when (select ttt from students3)
           >=
-- 982936784
 null then ref_0.student_id2 else ref_0.student_id2 end
       as c18, 
    ref_0.student_id as c19, 
    case when coalesce(null,
          (select xxxxxxxx from students3)
            ) *
-- 8936987
 ref_0.student_id then ref_0.student_id else ref_0.student_id end
       as c20
  from 
    students as ref_0
  where (null <
-- 706043324
 null) 
    and (ref_0.student_id2 |
-- 991810563
 case when (ref_0.student_id MOD
-- 1186631626
 null) 
          or (((1=1)) 
            or (null =
-- 917679292
 (select ttt from students3)
                )) then (select xxxxxxxx from students3)
           else (select xxxxxxxx from students3)
           end
        )), 

jennifer_1 AS (select  
    subq_0.c0 as c0, 
    subq_0.c0 as c1, 
    case when (select xxxxxxxx from students3)
           |
-- 937558955
 29 then subq_0.c0 else subq_0.c0 end
       as c2, 
    case when (subq_0.c0 is NULL) 
        and (subq_0.c0 is not NULL) then subq_0.c0 else subq_0.c0 end
       as c3, 
    subq_0.c0 as c4
  from 
    (select  
          ref_4.student_id3 as c0
        from 
          students as ref_1
            left join students as ref_2
              right join students3 as ref_3
                inner join students as ref_4
                  inner join students3 as ref_5
                  on (ref_4.student_id &
-- 1780695788
 ref_5.ttt)
                on (ref_5.ttt XOR
-- 993967637
 ref_3.student_id4)
              on (ref_4.student_id *
-- 2147469841
 ref_5.xxxxxxxx)
            on (ref_1.student_id3 is NULL)
        where ref_1.student_id &&
-- 221558440
 ref_3.ttt) as subq_0
  where case when (select ttt from students3)
           OR
-- 318561886
 subq_0.c0 then subq_0.c0 else subq_0.c0 end
       is not NULL)
select  
    subq_1.c0 as c0, 
    ref_6.c7 as c1, 
    subq_1.c0 as c2
  from 
    jennifer_0 as ref_6
        inner join students as ref_7
        on ((select xxxxxxxx from students3)
               !=
-- 2145174067
 ref_6.c18)
      right join (select  
            ref_8.student_id4 as c0
          from 
            students3 as ref_8
          where ref_8.ttt AND
-- 1344247686
 ref_8.ttt) as subq_1
      on ((select ttt from students3)
             =
-- 1797073940
 coalesce(null,
            (select xxxxxxxx from students3)
              ))
  where case when (ref_7.student_id3 is NULL) 
        or ((select xxxxxxxx from students3)
             <
-- 1450573622
 VALUES
-- 103827878
(
            ref_6.c18)) then nullif((select ttt from students3)
          ,
        null) else nullif((select ttt from students3)
          ,
        null) end
       MOD
-- 410409117
 (select ttt from students3)
      
